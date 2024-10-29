From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Errors when calling `l3build save <test-file>` or `l3build doc`, "can't locate TeXLive/TLUtils.pm"
Date: Tue, 29 Oct 2024 21:13:45 +0000
Message-ID: <352194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352194
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `l3build save <testfile>` or `l3build doc` I get the following error (former case):
```latex
Can't locate TeXLive/TLUtils.pm in @INC (you may need to install the TeXLive::TLUtils module) (@INC 
entries checked: /nix/store/tlpkg /nix/store/texmf-dist/scripts/texlive /nix/store/dzpbpl7fi04y4xj8a
nx0inrgci157xg1-texlive-scripts-70585-tex/scripts/texlive /nix/store/dzpbpl7fi04y4xj8anx0inrgci157xg
1-texlive-scripts-70585-tex/scripts/texlive /nix/store/ww69rb7srifikvilg39q4v8n9h1zcssf-perl-5.38.2/
lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/ww69rb7srifikvilg39q4v8n9h1zcssf-per
l-5.38.2/lib/perl5/site_perl/5.38.2 /nix/store/ww69rb7srifikvilg39q4v8n9h1zcssf-perl-5.38.2/lib/perl
5/5.38.2/x86_64-linux-thread-multi /nix/store/ww69rb7srifikvilg39q4v8n9h1zcssf-perl-5.38.2/lib/perl5
/5.38.2) at /nix/store/ni7ny7ddivm9p686x7gfrpsaxb09466p-texlive-scripts-70585/bin/mktexfmt line 45.
BEGIN failed--compilation aborted at /nix/store/ni7ny7ddivm9p686x7gfrpsaxb09466p-texlive-scripts-705
85/bin/mktexfmt line 45.
I can't find the format file `pdflatex.fmt'!
...ive-2023-env-texmfdist/scripts/l3build/l3build-check.lua:97: ./build/test/test.log: No such file 
or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup a latex package project with l3build
2. Create a test fixture called `test.lvt` or add some documentation using
3. Run `l3build save test` or `l3build doc`.

### Expected behavior
I expected the standard behavior, which is that the l3build binary compiles the `text.lvt` file and saves some kind of structure reproducible test output.

### Additional context
This seems to be related to https://github.com/NixOS/nixpkgs/issues/6764, but calling udpmap works fine for me, so maybe whatever fixed that problem could be applied here too.

### Notify maintainers

No maintainers.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352194
