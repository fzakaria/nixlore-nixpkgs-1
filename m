From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.jdk8
Date: Wed, 17 Jan 2024 20:07:55 +0000
Message-ID: <281618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281618
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.jdk8

Note: `openexr` error is already fixed in staging. [0b9653816fd556a127b0b9600f7f67cf34de40e5](https://github.com/NixOS/nixpkgs/commit/b4ac0c8d9863b80b5fa7086c7be30a975e0ff4fa) is cherry-picked.

### Build log

```
/build/source/hotspot/src/share/vm/utilities/globalDefinitions_gcc.hpp:238:39:
 error: ‘isnanf’ was not declared in this scope; did you mean ‘isnan’?
  238 | inline int g_isnan(float  f) { return isnanf(f); }
```
Log file: [pkgsMusl.openjdk.txt](https://github.com/NixOS/nixpkgs/files/13968245/pkgsMusl.openjdk.txt)


### Additional context

No failure in:
* pkgs.jdk
* pkgs.jdk8
* pkgs.jdk11
* pkgs.jdk17
* pkgs.jdk20
* pkgs.jdk21
* pkgsMusl.jdk
* pkgsMusl.jdk11
* pkgsMusl.jdk17
* pkgsMusl.jdk20
* pkgsMusl.jdk21
* pkgsMusl.openjdk8-bootstrap

So it is something specific to `pkgsMusl.jdk8`.

### Notify maintainers

@edwtjo


## Reference

* PR making `pkgsMusl.jdk8` broken for musl: https://github.com/NixOS/nixpkgs/pull/281621

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281618
