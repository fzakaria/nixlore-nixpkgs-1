From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pristine-tar
Date: Sat, 08 Feb 2025 21:23:15 +0000
Message-ID: <380466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380466
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

pristine-tar can regenerate a pristine upstream tarball using only a small binary delta file and a revision control checkout of the upstream branch.

The package also includes a pristine-gz command, which can regenerate a pristine .gz file, a pristine-bz2 for .bz2 files, and a pristine-xz for .xz files.

The delta file is designed to be checked into revision control along-side the upstream branch, thus allowing Debian packages to be built entirely using sources in revision control, without the need to keep copies of upstream tarballs.

An optional upstream signature may be attached to tarballs for verification by, for example, dpkg-source(1). 

### Upstream homepage

https://packages.debian.org/bookworm/pristine-tar

### Source URL

http://deb.debian.org/debian/pool/main/p/pristine-tar/pristine-tar_1.50.tar.xz

### License

GPL

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin, Exotic

### Additional context

This is (mostly?) perl code, so should be platform independent.

In typical fashion this looks deceptively easy:

```
  pristine-tar = pkgs.perlPackages.buildPerlPackage {
          pname = "pristine-tar";
          version = "1.50";
          buildInputs = [
            pkgs.which
            pkgs.shunit2
            pkgs.git
            pkgs.xdelta
          ];
          nativeBuildInputs = [ pkgs.zlib ];
          src = pkgs.fetchurl {
            url = "http://deb.debian.org/debian/pool/main/p/pristine-tar/pristine-tar_1.50.tar.xz";
            hash = "sha256-mpeQ7d3S1ViNqHy8Lf0iPc0JZ5dMWwvd9zTUm6hdf2o=";
          };
        };
```

But pristine tar appears to depend on a legacy version of xdelta (in addition to the current version) for backboard compatibility (not sure how important this is). Debian has 1.1.3. Without it the build tests fail.

Compiling such an old version of xdelta looks like it is going to be painful, it wants glib-config, and current versions of glib do not supply it.

Debian has a patch "Switch from glib1.2 to glib2.0", maybe that might help, but am starting to lack enthusiasm. Regardless, wanted to document my current progress.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380466
