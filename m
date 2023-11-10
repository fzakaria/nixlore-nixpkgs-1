From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.pillow-heif: disable test on darwin
Date: Fri, 10 Nov 2023 11:17:52 +0000
Message-ID: <266647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266647
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream in response to an issue created a test, that would crash opencv somewhere in x265, but that crash does not happen on nixpkgs.
```
pillow-heif-aarch64-darwin> ______________________________ test_opencv_crash _______________________________
pillow-heif-aarch64-darwin> 
pillow-heif-aarch64-darwin>     def test_opencv_crash():
pillow-heif-aarch64-darwin>         # https://github.com/bigcat88/pillow_heif/issues/89
pillow-heif-aarch64-darwin>         path_to_test_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "opencv_bug.py")
pillow-heif-aarch64-darwin>         if sys.platform.lower() == "darwin":
pillow-heif-aarch64-darwin> >           with pytest.raises(CalledProcessError):
pillow-heif-aarch64-darwin> E           Failed: DID NOT RAISE <class 'subprocess.CalledProcessError'>
pillow-heif-aarch64-darwin> 
pillow-heif-aarch64-darwin> /private/tmp/nix-build-python3.11-pillow-heif-0.13.0.drv-0/source/tests/opencv_test.py:156: Failed
pillow-heif-aarch64-darwin> ----------------------------- Captured stdout call -----------------------------
pillow-heif-aarch64-darwin> {'libheif': '1.15.2', 'HEIF': 'x265 HEVC encoder (3.5+1-f0c1022b6)', 'AVIF': 'AOMedia Project AV1 Encoder 3.6.1'}
```
## Description of changes

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266647
base-commit: edbaace5a0a4c585f358c195b7fea420cd4aeb0d
