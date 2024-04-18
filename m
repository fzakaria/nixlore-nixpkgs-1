From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Thu, 18 Apr 2024 15:48:11 +0000
Message-ID: <304761.rc1571005931@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1570361465@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1570361465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1571005931
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -43,14 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> -  cargoRoot = "rust-src";
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";

> We could use `cargoHash`.

Doesn't look like it's working.
```
┃        > unpacking source archive /nix/store/qyrbgxh64055v3v93dbasp8x6s2xhg4r-source
┃        > source root is source
┃        > Executing cargoSetupPostUnpackHook
┃        > unpacking source archive
┃        > do not know how to unpack source archive
```

We are not using `rustPlatform.buildRustPackage` to build a "rust-only package" here.
This is rather a [non-rust package that contain rust code](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-non-rust-packages-that-include-rust-code-compiling-non-rust-packages-that-include-rust-code) along with C.
