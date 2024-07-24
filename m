From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Wed, 24 Jul 2024 04:16:50 +0000
Message-ID: <329482.rc1689088386@nixpkgs.nixlore.dev>
In-Reply-To: <329482.patch.7034c34fd051@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev> <329482.patch.7034c34fd051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#discussion_r1689088386
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -7,32 +7,41 @@
> [...]
>  rustPlatform.buildRustPackage {
>    inherit version src;
>  
>    pname = "komac";
>  
> -  cargoHash = "sha256-CDPN90X3m/9FRLolAVCIcAuajZbB5OAgLcFXq2ICS8g=";
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

>Use cargoLock.lockFile instead of cargoHash because using cargoHash returns this error:

https://github.com/NixOS/nixpkgs/blob/13da3c09fb023da02ff4752096e7854338d141d4/doc/languages-frameworks/rust.section.md?plain=1#L55-L64

In this Rust packaging guide, there are both cargoHash and Cargo.lock examples.
Which way is desirable?

https://github.com/NixOS/nixpkgs/pull/296350

>No git dependency in the Cargo.lock https://github.com/russellbanks/Komac/blob/f0bce16d8dd8d78fb5ea0bdcb45a64831cef7470/Cargo.lock

I was thinking we can simply updating the cargoHash field. 🤔
