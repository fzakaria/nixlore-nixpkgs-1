From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 10:37:16 +0000
Message-ID: <314268.rc1632020795@nixpkgs.nixlore.dev>
In-Reply-To: <314268.rc1631988879@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev> <314268.rc1631988879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#discussion_r1632020795
X-GitHub-Login: dianqk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -48,7 +48,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    (runCommand "0001-dynamically-patchelf-binaries.patch"
> +      {
> +        CC = stdenv.cc;
> +        patchelf = patchelf;
> +        libPath = "${libPath}";
> +      } ''
>        export dynamicLinker=$(cat $CC/nix-support/dynamic-linker)
>        substitute ${./0001-dynamically-patchelf-binaries.patch} $out \

I don't think this introduces any new regressions. I removed `$ORIGIN/../lib`, but I replaced it with `--add-rpath`.
Furthermore, I changed this because that `rust-lld` requires `$ORIGIN/../../../`.
