From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Sun, 05 Jan 2025 17:59:01 +0000
Message-ID: <370719.rc1903315236@nixpkgs.nixlore.dev>
In-Reply-To: <370719.rc1903283467@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev> <370719.rc1903283467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#discussion_r1903315236
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
> @@ -32,9 +34,10 @@
>  }:
>  
>  let
> +
>    davinci = (
>      stdenv.mkDerivation rec {
> -      pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
> +      pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}-base";

This is mostly to be able to identify the derivations for the raw extracted package (-base) and the main (user-facing) package, which would otherwise both be called "<hash>-davinci-resolve-studio" with completely different directory structure. I'm not sure what the convention here is, but buildFHSEnv does a similar thing.
