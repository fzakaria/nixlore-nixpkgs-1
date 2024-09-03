From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override rust toolchain since #319153
Date: Tue, 03 Sep 2024 00:48:01 +0000
Message-ID: <326112.c2325422496@nixpkgs.nixlore.dev>
In-Reply-To: <326112@nixpkgs.nixlore.dev>
References: <326112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326112#issuecomment-2325422496
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also hitting this. I don't have a minimal flake but I can at least offer the error message which seems to be missing from the OP.

```
       error: attribute 'unwrapped' missing
       at /nix/store/0qzq33hvd7194rbl6xkv5hs2yj4nhbj4-source/pkgs/build-support/rust/build-rust-crate/default.nix:22:63:
           21|     (lib.splitString "," (lib.removePrefix "--target=" (
           22|       lib.elemAt (lib.filter (f: lib.hasPrefix "--target=" f) pkgsBuildBuild.rustc.unwrapped.configureFlags) 0)
             |                                                               ^
           23|     ));

```
