From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: patch test needspkgmod.d
Date: Mon, 02 Dec 2024 19:55:55 +0000
Message-ID: <351090.rc1866528796@nixpkgs.nixlore.dev>
In-Reply-To: <351090.patch.2f2926f59389@nixpkgs.nixlore.dev>
References: <351090@nixpkgs.nixlore.dev> <351090.patch.2f2926f59389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351090#discussion_r1866528796
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
> @@ -82,6 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
>        extraPrefix = "dmd/";
>        hash = "sha256-N21mAPfaTo+zGCip4njejasraV5IsWVqlGR5eOdFZZE=";
>      })
> +  ] ++ lib.optionals (lib.versionOlder version "2.111.0") [
> +    (fetchpatch {
> +      url = "https://github.com/dlang/dmd/commit/dfe0f34b2aa59e6cf4526c9af8069e08638149bc.patch";

This commit is not on a live branch, so I think this URL will eventually expire.
