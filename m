From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker images built through `pkgsCross`+`pkgsMusl` contain build host artifacts
Date: Fri, 31 May 2024 20:36:08 +0000
Message-ID: <316114.c2142944742@nixpkgs.nixlore.dev>
In-Reply-To: <316114@nixpkgs.nixlore.dev>
References: <316114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316114#issuecomment-2142944742
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this attribute:

```
$ nix path-info -r $(nix-build -A pkgs.pkgsCross.aarch64-multiplatform-musl.stdenv.cc.cc.libgcc)
/nix/store/1q9vc0lq7qjlfjz47mfmlzdf86c543jy-xgcc-13.2.0-libgcc
/nix/store/yfp7dr8m7zi7kxk49wd714gwvhb105hf-libunistring-1.1
/nix/store/ic63ay0py10fyryaw7345k4ps32da33w-libidn2-2.3.7
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52
/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26
/nix/store/chajrzn23i49lv3arl88kazcdm9201gy-musl-aarch64-unknown-linux-musl-1.2.3
/nix/store/4pi3kp3hlpgzp0g44kgn4zdnz8d4ar6r-musl-aarch64-unknown-linux-musl-1.2.3-bin
/nix/store/qmy4xjnf8zirvx1zq6ddg8fqzg87lfxy-linux-headers-6.7
/nix/store/r5fxr6v5g7bll3x2m9hsxwg3p4acnl8g-musl-aarch64-unknown-linux-musl-1.2.3-dev
/nix/store/gj8i2ag65dgph4pi89bc34ziaklp2bi4-aarch64-unknown-linux-musl-gcc-13.2.0-libgcc
```

For comparison `glibc` one is a standalone `libgcc` derivation:

```
$ nix path-info -r $(nix-build -A pkgs.pkgsCross.aarch64-multiplatform.stdenv.cc.cc.libgcc)
/nix/store/kimql93z5whx29s8h27fil9bwxnckxwn-libgcc-aarch64-unknown-linux-gnu-13.2.0
```
