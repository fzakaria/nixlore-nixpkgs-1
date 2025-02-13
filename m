From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tectonic: move to by-name
Date: Thu, 13 Feb 2025 07:30:42 +0000
Message-ID: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Background:**
- there _might_ be a new tectonic release coming up, so I think it would be a good time to do some cleanups beforehand
- after the treewide re-format, the move is mostly trivial

**Details:**
1. the first commit is minimal: it simply moves the package files to `by-name` and keeps the entrypoints in `all-packages`
2. the second commit is a preparation for the third one: it makes `texpresso` depends on `tectonic.unwrapped` (dot) instead of `tectonic-unwrapped`(dash); this is necessary for the next commit
3. the third commit moves `tectonic-unwrapped` and `biber-for-tectonic` into the more manageable `aliases.nix`:

* `biber-for-tectonic -> tectonic.biber`
* `tectonic-unwrapped -> tectonic.unwrapped`

... therefore dropping all refs to tectonic in `all-packages`

**Note:**
- **I believe the 2nd and 3rd commits (i.e. dropping from `all-packages`) make it more consistent with `pkgs/by-name`, but if it feels too involved, I am fine with keeping only the 1st commit (i.e. keeping the entrypoints in `all-packages`). Moreover:**

- The 2nd and the 3rd commits also have a downside: it seems that moving to aliases will make the dependency packages (`tectonic-unwrapped` and `biber-for-tectonic`) invisible to consumers; [they no longer show up in hydra evals](https://github.com/NixOS/nixpkgs/actions/runs/13302608858/attempts/1#summary-37146864727), so probably also not on search.nixos.org.

- Another option is to create:
	* `pkgs/by-name/te/tectonic-unwrapped` and
	* `pkgs/by-name/bi/biber-for-tectonic`

	... but then the nix source would be split and scattered into different directories. If this is more desirable, I can also implement it.

- Darwin ofborg failures seem unrelated; see https://github.com/NixOS/ofborg/issues/704. Ofborg happy on [x86_64-linux](https://github.com/NixOS/nixpkgs/pull/381668/checks?check_run_id=37148125045).

- This patch should lead to _zero_ rebuild; tested locally by checking these derivation paths:
```console
$ for attr in tectonic{,-unwrapped} tectonic.{unwrapped,biber} biber-for-tectonic texpresso; do nix eval --file . "$attr"; done
«derivation /nix/store/vaf0wmmvdwv9pz7g5ylwgz5wvkk3q0hm-tectonic-wrapped-0.15.0.drv»
«derivation /nix/store/bbid7fm9ydxlkh0c6mcab7d516s9rw0w-tectonic-0.15.0.drv»
«derivation /nix/store/bbid7fm9ydxlkh0c6mcab7d516s9rw0w-tectonic-0.15.0.drv»
«derivation /nix/store/sa6zaxap6n8gzah7r989y67ydbbdlbf6-perl5.40.0-biber-2.17.drv»
«derivation /nix/store/sa6zaxap6n8gzah7r989y67ydbbdlbf6-perl5.40.0-biber-2.17.drv»
«derivation /nix/store/ykl4gahw143p9qmx971wvgy0f1n8chag-texpresso-0-unstable-2025-01-29.drv»
```
Your hashes may be different because of different `HEAD`s, but the hashes should be the same before and after the patch.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381668
base-commit: 3b880a253d3cd54b9785412b4a4b67f8ee84a77d
