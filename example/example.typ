#import "../lib.typ": *

#show: slides.with(
  title: "Diatypst", // Required
  subtitle: "easy slides in typst",
  date: datetime.today().display("[day]/[month]/[year]"),
  authors: ("Author Name"),
  // Optional Style Options
  title-color: blue.darken(50%),
  ratio: 4/3, // aspect ratio of the slides, any valid number
  layout: "large", // one of "small", "medium", "large"
  toc: true,
  count: "dot", // one of "dot", "dot-section", "number", or none
  footer: true,
  theme: "normal", // one of "normal", "full"
  logo: "example/icon.png", // path to a logo image
  // footer-title: "Custom Title",
  // footer-subtitle: "Custom Subtitle",
  // theme: "full", // one of "normal", "full"
  // ... see the docs for more options
)

= About _diatypst_

== General

_diatypst_ is a simple slide generator for _typst_.

Features:

- easy delimiter for slides and sections (just use headings)
- sensible styling
- dot counter in upper right corner (like LaTeX beamer)
- adjustable color-theme
- default show rules for terms, code, lists, ... that match color-theme

This short presentation is a showcase of the features and options of _diatypst_.

Created with _diatypst_ v0.11.0, for the latest version and documentation, see the #link("https://mdwm.org/diatypst/")[diatypst guides].

== Usage

To start a presentation, initialize it in your typst document:

```typst
#import "@preview/diatypst:0.11.0": *
#show: slides.with(
  title: "Diatypst", // Required
  subtitle: "easy slides in typst",
  date: "01.07.2024",
  authors: ("John Doe"),
  title-color: blue.darken(50%),
  ... // more options
)
...
```

Then, insert your content.

- Level-one headings corresponds to new sections.
- Level-two headings corresponds to new slides.

== Options

These are the basic options you can set when calling `#show: slides.with(...)`:

#table(
  columns: (auto, 1fr, auto),
  table.header(
    [*Keyword*],
    [*Description*],
    [*Default*],
  ),
  [*title*], [Title of your Presentation, visible also in footer], [`none` but required!],
  [*subtitle*], [Subtitle, also visible in footer], [`none`],
  [*date*], [A normal string presenting your date], [`none`],
  [*authors*], [Either string or array of strings], [`none`],
  [*logo*], [Logo file to display on the first slide], [`none`],
)

Ofc you can also control the styling and slide components, see next slides -> 

== Styling

These are some more advanced options to style your slides, e.g. colors, layout, and theme.

#table(
  columns: (auto, 1fr, auto),
  table.header(
    [*Keyword*],
    [*Description*],
    [*Default*],
  ),
  [*layout*], [One of "small", "medium", "large", adjusts sizing of the elements on the slides], [`"medium"`],
  [*ratio*], [Aspect ratio of the slides, e.g. 16/9], [`4/3`],
  [*title-color*], [Color to base the elements of the presentation on], [`blue.darken(50%)`],
  [*bg-color*], [Background color of the slides, can be any color], [`white`],
  [*theme*], [Slide theme, either "normal" or "full"], [`"normal"`],
)

Note: the full theme adds more styling to the slides, similar to a a full LaTeX beamer theme.

== Slide Components

These options control the slide components, e.g. page counter, table of contents, and footer.

#table(
  columns: (auto, 1fr, auto),
  table.header(
    [*Keyword*],
    [*Description*],
    [*Default*],
  ),
  [*count*], [Page counter style, either "dot", "number", "dot-section", or `none`], [`"dot"`],
  [*toc*], [Whether to display the table of contents], [`true`],
  [*heading-numbering*], [Numbering of headings in toc], [`"1.a"`],
  [*slide-numbering*], [Numbering of continuation slides], [`"(i)"`],
  [*footer*], [Whether to display the footer at the bottom], [`true`],
  [*footer-title*], [Custom text in the footer title (left)], [Same as *title*],
  [*footer-subtitle*], [Custom text in the footer subtitle (right)], [Same as *subtitle*],
  [*first-slide*], [Whether to include the default title slide], [`true`],
)

= Default Styling in diatypst

== Terms, Code, Lists

_diatypst_ defines some default styling for elements, e.g Terms created with ```typc / Term: Definition``` will look like this

/ *Term*: Definition

A code block like this

```python
// Example Code
print("Hello World!")
```

Lists have their marker respect the `title-color`

#columns(2)[
  - A
    - AAA
      - B
  #colbreak()
  1. AAA
  2. BBB
  3. CCC
]



== Tables and Quotes <label1>



#columns(2)[
  Look at this styled table
  #table(
    columns: 3,
    [*Header*],[*Header*],[*Header*],
    [Cell],[Cell],[Cell],
    [Cell],[Cell],[Cell],
  )
  #colbreak()
  compared to an original one
  #table(
    stroke: 1pt,
    columns: 3,
    [*Header*],[*Header*],[*Header*],
    [Cell],[Cell],[Cell],
    [Cell],[Cell],[Cell],
  )
]

And here comes a quote

#quote(attribution: [Plato])[
  This is a quote
]

And finally, web links are styled like this: #link("https://typst.app")[typst.app]

== Links to other slides

Similar to beamer, you can link to headings on other slides, useful for appendices etc.

For example, this links to the #ref(<label1>, supplement: "preceding slide") or this to the last slide: @last

It uses the reference syntax of typst, for a detailed explanation see the #link("https://mdwm.org/diatypst/guides/link-slide.html")[diatypst guides].

= Additional

== More Info

For more information, visit the #link("www.github.com/skriptum/diatypst")[diatypst repository]. The package is also available on the #link("https://typst.app/universe/package/diatypst")[typst universe].

For Issues and Feature Requests, please use the GitHub Repo.

To find the source code for this presentation, visit the #link("https://github.com/skriptum/diatypst/tree/main/example")[example folder on GitHub]. An minimal template can also be #link("https://github.com/skriptum/diatypst/blob/main/template/main.typ")[found here]

== Inspiration <last>

this template is inspired by #link("https://github.com/glambrechts/slydst")[slydst], and takes part of the code from it. If you want simpler slides, look here!

The word _diatypst_ is inspired by

#columns(2)[
  #image("diaprojektor.jpg", height: 3cm)
  the ease of use of a #link("https://de.wikipedia.org/wiki/Diaprojektor")[Diaprojektor] (German for Slide Projector)

  #colbreak()

  #image("diatype.jpg", height: 3cm)
  and the #link("https://en.wikipedia.org/wiki/Diatype_(machine)")[Diatype] (60s typesetting machine)
]
