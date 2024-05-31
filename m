From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker images built through `pkgsCross`+`pkgsMusl` contain build host artifacts
Date: Fri, 31 May 2024 20:26:16 +0000
Message-ID: <316114.c2142933235@nixpkgs.nixlore.dev>
In-Reply-To: <316114@nixpkgs.nixlore.dev>
References: <316114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316114#issuecomment-2142933235
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice one! Let's see if I can find the attribute for that `musl` instance to look closer. It's definitely not one of these two:
```
$ nix path-info -r $(nix-build -A pkgsCross.aarch64-multiplatform.pkgsMusl.musl)
/nix/store/f4j5w38v315jahfg1bifwg6yzqzb8cyi-musl-aarch64-unknown-linux-musl-1.2.3
$ nix path-info -rsSh $(nix-build -A pkgsCross.aarch64-multiplatform.pkgsMusl.stdenv.cc.libc)
/nix/store/chajrzn23i49lv3arl88kazcdm9201gy-musl-aarch64-unknown-linux-musl-1.2.3          3.8M    3.8M
```
Which probably means `layered-image` does something unusual.

> /nix/store/gj8i2ag65dgph4pi89bc34ziaklp2bi4-aarch64-unknown-linux-musl-gcc-13.2.0-libgcc

(To state the obvious) It's a `libgcc` output for a `gcc` cross-compiler (and not a standalone `libgcc` derivation). It uses a problematic `lib/libgcc_s.so.1` layout that does not match upstream's `gcc` which usually assumes host libraries.  The assumption is hidden in `common/strip-attributes.nix`:
```
  # $lib (host != target):
  # `- <TARGET>/lib/*.{la,so}: TARGET
  #
  # $lib (host == target):
  # `- lib/*.{la,so}: HOST
```
I'll have a look.
