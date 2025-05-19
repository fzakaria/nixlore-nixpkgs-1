From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rm empty inherit
Date: Mon, 19 May 2025 02:59:05 +0000
Message-ID: <408584.rc2094758929@nixpkgs.nixlore.dev>
In-Reply-To: <408584.patch.43ce4eae1b65@nixpkgs.nixlore.dev>
References: <408584@nixpkgs.nixlore.dev> <408584.patch.43ce4eae1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408584#discussion_r2094758929
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcemu/package.nix b/pkgs/by-name/rp/rpcemu/package.nix
> @@ -59,9 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>        using them with RPCEmu.
>      '';
>      license = lib.licenses.gpl2Plus;
> -    maintainers = builtins.attrValues {
> -      inherit (lib.maintainers) ;
> -    };
> +    maintainers = with lib.maintainers; [ ];

This was introduced in https://github.com/NixOS/nixpkgs/commit/cab2a1296e683e21f6aa43e048eb9d6f8b89a408#diff-e34b09f53caa0dcf521a30958db3b6f8bd06d3f174558bd4e3a5247ab0f13acf.
