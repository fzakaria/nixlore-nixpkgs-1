From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-render-docs: Parsing error when nesting blocks without ::::
Date: Sun, 01 Dec 2024 11:52:59 +0000
Message-ID: <360750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360750
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When a block opened with `:::` contains another block using the same, both blocks are closed by the first `:::` encountered.  The second `:::` is rendered as text.

## Steps To Reproduce

0. Use the following in documentation (in my case, a `nixdoc` comment under `lib/`) :
```md
:::{.example}
## Showcase a parse error in `nixos-render-docs`
Consider having a note in here:

:::{.note}
Note not not
:::
:::
```
1. Render the documentation (`nix-build doc`)
2. Open the result in a browser, navigate to the testcase.

(there's presumably a way to run `nixos-render-docs` outside of nixpkgs' documentation as well)

## Expected behavior

Nesting blocks (without using `::::`) should either cause a parse error, or only the innermost block should be closed by `:::`.

The latter seems preferable, as the `::::` syntax is:
- apparently undocumented: I only learnt of it by checking the source code before opening a bug ;
- significantly less discoverable: while a user may likely intuit that they can nest blocks, needing a different syntax for it came as a surprise (and it remained unclear whether deeper nesting would require `:::::`, `::::::` and so on) ;
- not composable: users must modify blocks when moving part of a document into or out of a block.

## Additional context

Issue encountered when writing documentation for `lib.packagesFromDirectoryRecursive`: #359898

## Notify maintainers

@NixOS/documentation-team

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360750
