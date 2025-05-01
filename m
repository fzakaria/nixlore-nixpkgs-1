From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix patsh cross patching
Date: Thu, 01 May 2025 00:31:51 +0000
Message-ID: <403184.rc2069707343@nixpkgs.nixlore.dev>
In-Reply-To: <403184.patch.69c74ba1fe7e@nixpkgs.nixlore.dev>
References: <403184@nixpkgs.nixlore.dev> <403184.patch.69c74ba1fe7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403184#discussion_r2069707343
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -37,6 +41,12 @@ stdenvNoCC.mkDerivation (finalAttr: {
>      qrencode
>      xdg-utils
>      zbar
> +    # needed for cross
> +    # TODO: somehow splice the packages in stdenvNoCC.initialPath and use that

`__splicedPackages.stdenvNoCC.initialPath` doesn't work and `import ../../../stdenv/generic/common-path.nix { pkgs = __splicedPackages; }` got too ugly
