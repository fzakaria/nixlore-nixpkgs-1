From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:35:09 +0000
Message-ID: <398815.rc2044322652@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044245005@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044322652
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -12,28 +16,26 @@ let
> [...]
> -      inherit
> -        hash
> -        url
> -        pname
> -        version
> -        ;
> -      name = "${pname}-${version}.wasm";
> +    stdenv.mkDerivation (finalAttrs: {

> sha256 suffix only used for process plugins

it did work for the main plugins (i.e. json, markdonw, typescript, toml, files did get properly formatted)
