From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: cleanup, modernize
Date: Sat, 12 Apr 2025 12:23:08 +0000
Message-ID: <398126.rc2040646439@nixpkgs.nixlore.dev>
In-Reply-To: <398126.patch.dc0bd9c851aa@nixpkgs.nixlore.dev>
References: <398126@nixpkgs.nixlore.dev> <398126.patch.dc0bd9c851aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398126#discussion_r2040646439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -33,36 +41,35 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    VERGEN_GIT_SHA = "v${finalAttrs.version}";
>  
>      # rustflags as defined in the upstream's .cargo/config.toml
>      RUSTFLAGS =
>        let
>          target = stdenv.hostPlatform.config;
> -        targetFlags = rec {
> +        targetFlags = lib.fix (self: {

TIL, thanks !
