From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 20 Apr 2025 18:26:14 +0000
Message-ID: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR:

- Is a better and updated version of #396914
- Add a new check `nixpkgs-manual.tests.check-formatting` (541861cefb2be3dbdc5702f57fdc470f0751bd16) using [`prettier`](https://prettier.io)
- Manually reformat some parts of the documentation to make it standard compliant with Markdown (3e924224a5235ff29013f5de667a5653cb4d9895, 77f7f186dd971b86850b02c0e6726ee25aba0575, cd5e67f8e908dd88344e69347ff680a6933520ed)
- Enable Python code blocks reformatting (c82b948efabee3e6c69fcc6b6380f303fd91efc1) thanks to [`markdown-code-runner`](https://github.com/drupol/markdown-code-runner)
- Reformat the whole `doc/` directory with `prettier` (822d5fc7bc48ce31005c50c081379bc425d78687)

### ⚠️ About definition lists

The most controversial point is the handling of *definition lists*, commonly written as:
```markdown
Term
: Definition of the term
```
This format is part of what is referred to as “Markdown Extended” [1], but it is not part of the original or CommonMark specification. As a result, tools like `prettier`, which are widely adopted for Markdown formatting, do support basic definition lists, but they **fail to preserve structure when those lists are nested**.

Example: Nested definition list before and after Prettier formatting
**Before:**
```markdown
Term 1
: Definition of term 1
  Term 2
  : Definition of term 2
```
**After:**
```markdown
Term 1
: Definition of term 1
Term 2
: Definition of term 2
```
[Try it in the Prettier playground](https://prettier.io/playground/#N4Igxg9gdgLgprEAuEAVOAnAtgAgIwA6USOAInAGYCWUVMV0OEFO82+ROO67ATJzhLlqteo2atMuflCIgANCAgAHMVADOyUAEMMGCAHcACroSaU2gDYHtAT02KARhm1gA1nBgBlbVjgAZGjhkCit1OEUIRwArODAYAHUXZWQQZQw4cIwAN2CnF3dPL2VXGgBzZBgMAFcIkHCsKkqaurgAD2VMKj9YKwB5TpcYCAwjCHU6BihUhAATBRB2we6EGCseKF0qTJCwuomoMss4AEVqiHhdy3DFaPU2r3Ljs4vgpFDruoBHc-gjfWU5hA2nUAFooHA4LMoQsqtoqJZygBhCBYLDaVJWSwLA5HOAAQRgVSojmqf0wgQhVxuIAAFjAsJYErS6JkSmA4F4zJNsnRbKkwOoHCBsrUAJJQaGwLxgDBUVT4yVeGC2Y7UurpcZwJLaFIodKZTC5BY0LIwf7aMro9WKEoYLKpdEYNyzQzTW1y2AJKizGC05AADgADIoMj8qBkLVaMe89oo1o5vb7-UheIpquFUNpHOYPjS4FhHFDobN-NpDtVLXAAGIjdFE8qYskQEAAX1bQA)

I agree that these nested definitions add meaningful structure. Unfortunately, there is currently **no way to configure `prettier` to preserve this structure** or disable this specific behavior.

### The compromise solution

Rather than remove these lists or leave them unformatted (which would fail the automated check), I chose to preserve the meaning **and** pass `prettier` formatting by wrapping nested definitions in bullet points.

Rewritten as list items: preserves meaning, passes Prettier
**Before:**
```markdown
- Term 1
  : Definition of term 1
  - Term 2
    : Definition of term 2
```
**After (identical output):**
```markdown
- Term 1
  : Definition of term 1
  - Term 2
    : Definition of term 2
```
[Try it in the Prettier playground](https://prettier.io/playground/#N4Igxg9gdgLgprEAuEBaABAFTgJwLboCMAOlOukugCJwBmAllPTPdOhLevPkaeRth4AmPuQrU6jZqzIcuuAiKggANCAgAHFtADOyUAEMcOCAHcACkYR6UBgDamDATz1qARjgNgA1nBgBlAzw4ABlGOGRaex04NQg3ACs4MBgAdU8NZBANHDgYnAA3CPdPHz9-DS9GAHNkGBwAV1iQGLx6OsbmuAAPDVx6YNh7AHk+zxgIHHMIHWloLIQAE1UQHrGBhBh7QSgjejzI6ObZqGq7OABFBoh4Q7sYtQSdbv8a86ubiKQo++aAR2u8HMJg0NhABh0qCgcDgi1hK3qBnodhqAGEIHg8AYsvY7CsTmc4ABBGD1ehuBpA3BhaF3B4gAAWMDwdlSDOYeUqYDg-ms0gKzCcWTAOlcIAKTQAklA4bB-GAcPQtESZf4YE5znTmjkZnB0gZMigcnlcEUVox8jBgQZqlitWpKjh8lksThvIszMoHYrYKl6IsYAzkAAOAAMalyAPouWttux3yOai2bj9AaDSCEagaMUwBjcNh+9LgeDcsLhixCBlODRtcAAYpMsaSajjKRAQABfDtAA)

This way:

- We retain all content and structure, including nesting.
- Formatting is consistent and passes checks.
- No manual work is needed to maintain consistency going forward.

Commit 3ae1d6b28ab0833b17f1b06c4ed499a0e86da72a applies the above compromise and updates the documentation accordingly. As seen in the screenshots hereunder, the generated HTML is slightly different, I would argue that the readability and clarity have improved.

Simple example (before, after)

![screenshot](https://github.com/user-attachments/assets/c3b96a55-9679-4945-b72d-a8a48d092b34)

Example with nested definition list (before, after)

![image](https://github.com/user-attachments/assets/ede5a929-a27d-474f-b095-c6ab8320bf27)

Let me know what you think! And if you disagree, perhaps it's worth considering a compromise so that we can benefit from an automated documentation checking system. The trade-off may well be worth it: would you rather rely on nested definition lists that aren't really standard and lose automation and checks, or accept a small compromise and gain all of that?

[1]: https://www.markdownguide.org/extended-syntax/

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/400369
base-commit: ed0d5e90254f660e1c1d9fd09256afab18854170
