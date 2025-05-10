From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sat, 10 May 2025 15:30:46 +0000
Message-ID: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Dangerzone](https://dangerzone.rocks/) is an application to defang potentially-dangerous documents/images and convert them to safe PDFs.

This requires Podman set up on the system (otherwise it will display a big error message about Podman not being available).

Please note that the SHA256 hashes of the containers are copy-pasted from `checksums-0.9.0.txt` provided by upstream (which I have verified the PGP signature of), I have therefore deliberately not converted them to SRI format.

Closes #189761

Potential improvements (I am unlikely to tackle any of these immediately unless a committer indicates that this will not be merged unless they are done):

- ~~perhaps we could avoid running (and patching to the point of totally rewriting) `download-tessdata.py` with a little work to parse `ocr-languages.json` directly in `postBuild`~~ I've now packaged the new tool `mazette` which dangerzone uses to download tesseract data, and written a `fetchMazetteDeps` to populate its cache in a FOD (like `fetchYarnDeps`) – feedback on this welcomed
- it would be nice to build the container from source rather than downloading it – but on the other hand, there's upstream work ongoing to decouple container updates from application updates, so that work would likely be wasted
  - does downloading the container imply `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`?
- getting the GUI tests working would be quite nice, currently they seem to cause python to abort
- packaging for Darwin? but I don't have a Darwin machine I can test on
- the app has a [hardcoded list of directories](https://github.com/freedomofpress/dangerzone/blob/c99c424f87bf35085fa39b7b36d5f94dc047c201/dangerzone/gui/logic.py#L115-L120) it searches for desktop entries in rather than using `$XDG_DATA_DIRS`, so it's unlikely to be able to find any applications to open the PDFs it produces – I think this should be fixed upstream rather than by patching it in nixpkgs

For my own reference: patches are from change `pzsmqmxp`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/405920
base-commit: eefd342e1c28efa586acb3b4abfcd8dad50a6132
