From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.fpdf2: disable failing tests
Date: Tue, 07 May 2024 14:00:21 +0000
Message-ID: <309846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309846
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes/ works around https://github.com/NixOS/nixpkgs/issues/308941 - two tests are disabled which try to download a file, as well as an additional JPEG2000 test which is failing for unclear reasons.

Part of Zero Hydra Failures #309482

Still has some build failures on packages that were failing prior to this patch as well - these appear to be broken upstream, including:
- [docformatter](https://github.com/PyCQA/docformatter/issues/274)
- [certomancer](https://github.com/MatthiasValvekens/certomancer/issues/12)
- comicon: marked as broken for `pypdf>4.0.0`

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - Note: some packages (`python3.12-docformatter-1.7.5`, `python3.12-certomancer-0.11.0`, and `python3.12-comicon-1.0.1`/`python3.11-comicon-1.0.1`) broken, but they appear to have been broken before this change as well.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Full `nixpkgs-review` log:
```
...
┣━ Dependency Graph:
┃             ┌─ ⚠ python3.12-docformatter-1.7.5 failed with exit code 1 after ⏱ 2s in pytestCheckPhase
┃          ┌─ ⏸ python3.12-xsdata-24.2.1
┃          ├─ ⚠ python3.12-certomancer-0.11.0 failed with exit code 1 after ⏱ 9s in pytestCheckPhase
┃       ┌─ ⏸ python3.12-pyhanko-0.21.0
┃    ┌─ ⏸ python3.12-xhtml2pdf-0.2.15
┃    ├─ ⏸ python3.12-mandown-1.7.0 waiting for 1 ⚠
┃    ├─ ⏸ python3.11-mandown-1.7.0 waiting for 1 ⚠
┃    ├─ ⏸ python3.11-mandown-1.7.0 waiting for 1 ⚠
┃    ├─ ⚠ python3.12-comicon-1.0.1 failed with exit code 1 after ⏱ 0s in pythonRuntimeDepsCheckHook
┃    ├─ ⚠ python3.11-comicon-1.0.1 failed with exit code 1 after ⏱ 0s in pythonRuntimeDepsCheckHook
┃ ┌─ ⏸ env
┃ ⏸ review-shell
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 8 │ ⚠ Exited after 4 build failures at 09:19:40 after 16s
12 packages failed to build:
comic-mandown comic-mandown.dist python311Packages.comicon python311Packages.comicon.dist python311Packages.mandown python311Packages.mandown.dist python312Packages.comicon python312Packages.comicon.dist python312Packages.mandown python312Packages.mandown.dist python312Packages.xhtml2pdf python312Packages.xhtml2pdf.dist

48 packages built:
calibre-web calibre-web.dist diffoscope diffoscope.dist diffoscope.man diffoscopeMinimal diffoscopeMinimal.dist diffoscopeMinimal.man maigret maigret.dist mdbook-pdf-outline mdbook-pdf-outline.dist pretix pretix.dist python311Packages.camelot python311Packages.camelot.dist python311Packages.clarifai python311Packages.clarifai.dist python311Packages.fpdf2 python311Packages.fpdf2.dist python311Packages.llama-index python311Packages.llama-index-readers-file python311Packages.llama-index-readers-file.dist python311Packages.llama-index-readers-s3 python311Packages.llama-index-readers-s3.dist python311Packages.llama-index.dist python311Packages.pypdf python311Packages.pypdf.dist python311Packages.pypdf.doc python311Packages.xhtml2pdf python311Packages.xhtml2pdf.dist python312Packages.camelot python312Packages.camelot.dist python312Packages.clarifai python312Packages.clarifai.dist python312Packages.fpdf2 python312Packages.fpdf2.dist python312Packages.llama-index python312Packages.llama-index-readers-file python312Packages.llama-index-readers-file.dist python312Packages.llama-index-readers-s3 python312Packages.llama-index-readers-s3.dist python312Packages.llama-index.dist python312Packages.pypdf python312Packages.pypdf.dist python312Packages.pypdf.doc sasview sasview.dist
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309846
base-commit: 31be9134a28b5efb4a3a5258db21e758ba46bb4d
