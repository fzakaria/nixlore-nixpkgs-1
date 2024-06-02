From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: manual structure should be configured through single source of truth
Date: Sun, 02 Jun 2024 12:04:03 +0000
Message-ID: <316651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316651
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The nixpkgs manual includes markdown files recursively at buildtime with custom `include` directives directly within the markdown documents

```{=include=} chapters
preface.chapter.md
```

Each document itself can include further documents.

https://github.com/NixOS/nixpkgs/blob/f5dafbfa830337ea4c0d3227b27f957007342e47/doc/manual.md.in

This functionallity is custom built using `nixos-render-docs`.

I think this approach has the following problems, which are hindering the documentation to evolve:

- Prevents humans from directly percieving the overall documenation structure.
- Lock-in to `nixos-render-docs` since this is the only tool to support the home-grown `ìnclude` directive.
- Multipage splitting in nrd (not implemented) would potentially produce different output pages than the input pages.
- Itention of such content lays on a meta-level. If this functionallity is wanted at all. It should also live on a meta-level  i.e. frontmatter or mdx, or any other de-facto standard.
- Since we built our own standard it requires custom handling and maintenance in nixos-render-docs. We could've used a simpler and more common standards here.
- Markdown preview is not possible for documents with `include` blocks. 
- The block is a placeholder at writing time, which makes it hard and requires additional brainload to estimate the final content.
- From the perspective of the writer of documentation you have to perfrom a lot of brain-jumps. Between those blocks. Which distracts from the intital goal, of writing documentation.

Instead I'd propse to change this behavior:

## Proposal

We should use a well designed config file to configure how these files come together in order. This would also make potential multi-page rebdering more consitently, where the input structure represents the output pages rather more closely.

This new structure would also allow documentation contributors to quickly locate and change documentation structure where they have to follow all those references manually right now. 

Example:

```json
# json/nix 
{
  page: "/",
  files: [
   "./preface.chapter.md"
   "..."
  ]
}
```

(Exact config strucutre may need some more architectural research)

In addition this would make the transition to multipage manuals much smoother, since every subset of documents could have its own route(s) explicitily configured.


## Implications

- This would imply that we need to reify documents / guides that belong together but where split in multiple files.
Documents should not include `stuff` in the middle, only at the start or the end (pre-pended / appended)

- Deduplication could suffer, if the same documentation is repeated. (We dont duplicate documentation anyways but place a reference, where concepts/keyword is introduced)



---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316651
