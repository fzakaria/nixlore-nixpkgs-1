From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Mon, 29 Jan 2024 16:55:40 +0000
Message-ID: <268559.rc1469907668@nixpkgs.nixlore.dev>
In-Reply-To: <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1469907668
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -1,29 +1,43 @@
>  { lib
>  , fetchFromGitHub
>  , rustPlatform
> +, testers
> +, tuxedo-rs
>  }:
>  let

Instead of using the `let ... in` construction in `callPackage` derivations it is generally better to use `rec` and re-use the variables inside `buildRustPackage` or `mkDerivation`. This allows to call `overrideAttrs` on the derivation and achieve the desired results.
