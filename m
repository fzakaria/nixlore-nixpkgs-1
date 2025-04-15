From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:05:00 +0000
Message-ID: <398815.rc2044267350@nixpkgs.nixlore.dev>
In-Reply-To: <398815.rc2044245918@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev> <398815.rc2044245918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#discussion_r2044267350
X-GitHub-Login: phanirithvij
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

will do
