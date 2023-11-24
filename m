From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `epdfinfo` for the NonGNU ELPA version Emacs package `pdf-tools`
Date: Fri, 24 Nov 2023 03:12:02 +0000
Message-ID: <269550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269550
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`pdf-tools` is available from both [MELPA](https://melpa.org/#/pdf-tools) and [NonGNU ELPA](https://elpa.nongnu.org/nongnu/pdf-tools.html), but the [bundling of the built `epdfinfo`, written for the Melpa version,](https://github.com/NixOS/nixpkgs/blob/216c141741a5afb1074c1d0ee711e0ed6432f479/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix#L243C7-L277C12) has [not been written for the NonGNU Elpa version](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix#L32C1-L33C7) .

**Metadata**

* homepage URL: https://github.com/vedang/pdf-tools
* source URL: https://github.com/vedang/pdf-tools
* license: GPL v3
* platforms: Linux, MacOS, Windows

**Note**
NonGNU ELPA is a somewhat recent addition to the Emacs ecosystem; I expect many Emacs package maintainers whose packages were previously available only via MELPA to make their package available on NonGNU ELPA as well; the latter comes enabled out-of-the-box in Emacs 28+ and provides an additional ["seal of quality"](https://git.savannah.gnu.org/cgit/emacs/nongnu.git/tree/README.org?id=b299b0d074a4762e99474ba443d37263f87ace1d#n218:~:text=**%20Rules%20for%20a,what%20it%20takes%3A) for their package.

Therefore, to preemptively eliminate any future issues like this one, it may be a good idea to do some light refactoring (i.e., in `nixpkgs`) to enable programmatically sharing these overrides (e.g., the one for `pdftools` linked above) for any packages that are present from multiple (NB, GNU ELPA also could also be subject to this) package archives.

**Priorities**

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269550
