From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl: enable builds for basic toolchain for common-ish platforms
Date: Fri, 09 Feb 2024 16:18:03 +0000
Message-ID: <287519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287519
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl: enable builds for basic toolchain for common-ish platforms
...for cache and tracking breakage in CI/hydra/nixpkgs-review

When using Nix to generate Musl container images (as Alpine alternative for smaller container images), most of the build wait times stems from the lack of fundamental toolchain cache. Things like `llvm` and `gcc` take a long time to build and is used for everything.

In the spirit of eventually fostering a larger Musl ecosystem, I suggest enabling cache for:
- the most fundamental packages only
- a single package version (the standard or latest)
- for no library
- for aarch64-linux and x86_64-linux only (no darwin)

Packages like:

* tier 1 (3%)
  - pkgsMusl.systemd [very desirable]
  - pkgsMusl.llvm / clang [critical]
  - pkgsMusl.gcc [critical]
* tier 2 (10%)
  - pkgsMusl.go
  - pkgsMusl.python3
  - pkgsMusl.rust
  - pkgsMusl.nodejs
  - pkgsMusl.ruby
* tier 3 (20%)
  - pkgsMusl.java (jdk, jre, kotlin)
  - pkgsMusl.ocaml
  - pkgsMusl.erlang_nox + elixir_nox (nox means without X11 Server, smaller)
  - pkgsMusl.zig
  - pkgsMusl.php
  - pkgsMusl.lua / luajit*
  - pkgsMusl.haskell*

The list of packages is debatable. But it is clear it should not grow but be reduced a bit.

I hope we can at least agree with the 3% (systemd, llvm, gcc).

Please suggest people that might be interested in this discussion. I wasn't sure who else to add here.

CC: @yu-re-ka @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287519
