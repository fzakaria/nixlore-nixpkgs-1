From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Wed, 06 Aug 2025 11:47:48 +0000
Message-ID: <401555.rc2256897366@nixpkgs.nixlore.dev>
In-Reply-To: <401555.rc2093607448@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev> <401555.rc2093607448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555#discussion_r2256897366
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -82,19 +84,21 @@ let
> [...]
> -    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
> +    owner = "luarvique";
> +    repo = "openwebrx";
> +    rev = "0e13d5f290430d127cf0accd4e3c29e7435ee645";
> +    hash = "sha256-fwU1aMsjMMiq3zffFs8tksnR5bhTdeoeDQTaaLM0p7M=";
>    };
>  
>    propagatedBuildInputs = [

The decoders are detected on runtime and called as Unix commands from python.
They are not needed for the build.
Some users may want to run `openwebrx`  servers without some of the decoders.

How about removing the optional decoders and utilities from the build
and moving them to `nixos/modules/services/web-apps/openwebrx.nix` ?
