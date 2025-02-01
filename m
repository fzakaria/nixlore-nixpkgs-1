From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmTools.runInLinuxImage is broken
Date: Sat, 01 Feb 2025 13:28:42 +0000
Message-ID: <378545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378545
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The `vmTools.runInLinuxImage` builder is broken. The following derivation fails to build on aarch64:

test.nix (put it in nixpkgs root):
```
let
  pkgs = import ./default.nix { system = "aarch64-linux"; };
in
with pkgs;

vmTools.runInLinuxImage (
  stdenvNoCC.mkDerivation {
    name = "runinlinuximage-test";

    diskImage =
      with vmTools;
      makeImageFromDebDist ({
        name = "debian-12.2-bookworm-arm64";
        fullName = "Debian 12.2 Bookworm (arm64)";
        packagesList = fetchurl {
          url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/dists/bookworm/main/binary-arm64/Packages.xz";
          hash = "sha256-0BVipzH8qTyKJYsENGU4xOTXqTgPBbksB7SRFqYUpEY=";
        };
        urlPrefix = "https://snapshot.debian.org/archive/debian/20231124T031419Z";
        packages = commonDebianPackages;
      });
    diskImageFormat = "qcow2";
    memSize = "2048"; # we need to be generous here

    dontUnpack = true;

    installPhase = ''
      echo foo > $out
    '';
  }
)
```

This version should reproduce the issue on x86_64 (haven't tested it)
```
let
  pkgs = import ./default.nix { system = "x86_64-linux"; };
in
with pkgs;

vmTools.runInLinuxImage (
  stdenvNoCC.mkDerivation {
    name = "runinlinuximage-test";

    diskImage = vmTools.diskImages.debian12x86_64;
    diskImageFormat = "qcow2";
    memSize = "2048"; # we need to be generous here

    dontUnpack = true;

    installPhase = ''
      echo foo > $out
    '';
  }
)
```

```
malte@braeburn ~/r/nixpkgs ((58570e75))> nix-build ./test.nix
this derivation will be built:
  /nix/store/8amj90c48rk0jyg2080hg21lnz978hn6-runinlinuximage-test.drv
building '/nix/store/8amj90c48rk0jyg2080hg21lnz978hn6-runinlinuximage-test.drv'...
/nix/store/74ksck0h16yf6g5z97clzspj01issm4m-stdenv-linux/setup: line 1146: install: command not found
Formatting '/build/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=4294967296 backing_file=/nix/store/p01bw1fqmj8ii8dy9lvy0ql7lswqlj9i-debian-12.2-bookworm-arm64/disk-image.qcow2 backing_fmt=qcow2 lazy_refcounts=off refcount_bits=16
/nix/store/7wd89x9038h5pqfymgc29fl5xdzzgdrs-vm-run: line 23: cat: command not found
```

The commit that introduced this bug is 58570e75d9bddede2a854b0f7cb8df7f1818c541.
cc @wolfgangwalther 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
see above
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.1-asahi, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/378545
