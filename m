From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 10:51:29 +0000
Message-ID: <398815.rc2044245918@nixpkgs.nixlore.dev>
In-Reply-To: <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.patch.0ae2e31243ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044245918
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -12,28 +16,26 @@ let
> [...]
> -        url
> -        pname
> -        version
> -        ;
> -      name = "${pname}-${version}.wasm";
> +    stdenv.mkDerivation (finalAttrs: {
> +      inherit pname version;
> +      src = fetchurl { inherit url sha256; };

Would it be possible to prefer `hash` here instead? I'm concerned that continuing to use `sha256` might introduce troubles in the context of the following related issues. 

https://github.com/NixOS/nixpkgs/issues/325892
https://github.com/NixOS/nixpkgs/pull/389461
