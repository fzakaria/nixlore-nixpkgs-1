From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 09:17:57 +0000
Message-ID: <314268.rc1631988879@nixpkgs.nixlore.dev>
In-Reply-To: <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev> <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#discussion_r1631988879
X-GitHub-Login: Mic92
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

I think 32-bit support never properly worked here, I would leave it to you, if you want to fix this in this pull request or later.
