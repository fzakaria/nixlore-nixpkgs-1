From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.rapidocr-onnxruntime with CUDA
Date: Mon, 10 Mar 2025 13:17:57 +0000
Message-ID: <388681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388681
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Here's a minimal flake I reproduce this with:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            cudaSupport = true;
          };
        };
      in
      {
      	packages.default = (pkgs.python312.withPackages (ps: with ps; [
	  rapidocr-onnxruntime
	]));
      }
    );
}
```
Then I run `nix build`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure, since it doesn't try to build with CUDA. Only CUDA build fails.

### Relevant log output
```console
> Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, yaml._yaml, PIL._imaging, PIL._imagingft, pyclipper._pyclipper, shapely.lib, shapely._geos, shapely._geometry_helpers, _cffi_backend, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 13)
       > /nix/store/1mwpw1ci8iykp44b5kaq21zibm9gpiqp-pytest-check-hook/nix-support/setup-hook: line 6:   277 Segmentation fault      (core dumped) /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 "${flagsArray[@]}"
       For full logs, run 'nix log /nix/store/cnp1c274miy4qi51p04bl7imbqd42rn1-python3.12-rapidocr-onnxruntime-1.4.4.drv'.
error: 1 dependencies of derivation '/nix/store/jacwp2c2fa0dwa0jz6mx2fhsmgmbfbyj-python3-3.12.8-env.drv' failed to build
```
### Additional context

I did a bisect on `nixpkgs`, and that's what it found for the [first bad commit](https://github.com/NixOS/nixpkgs/commit/73efae15bfdfd71081ba7a58fdd8bec2e392c31e):
```
73efae15bfdfd71081ba7a58fdd8bec2e392c31e is the first bad commit
commit 73efae15bfdfd71081ba7a58fdd8bec2e392c31e
Merge: eb974fbf137b eb4009247f67
Author: Pol Dellaiera <pol.dellaiera@protonmail.com>
Date:   Tue Feb 18 06:09:46 2025 +0100
```
Here's also the full build log: https://pastes.io/nix-build-fail

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250228.b27ba4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5k90vvmnhiyjfyz2fq2qcznb2l13c8x8-source`

Though note that the repro flake uses unstable instead

### Notify maintainers

@samuela @SomeoneSerge @pluiedev
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388681
