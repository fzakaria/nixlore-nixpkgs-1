From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 21:13:55 +0000
Message-ID: <376792.rc1929610636@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929610636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -214,12 +214,7 @@ stdenv.mkDerivation {
> [...]
>        [
> -        (substituteAll {
> -          src = ./nix-etag-1.15.4.patch;
> -          preInstall = ''
> -            export nixStoreDir="$NIX_STORE" nixStoreDirLen="''${#NIX_STORE}"
> -          '';
> -        })
> +        ./nix-etag-1.15.4.patch

Ah, I see. While this patch legitimately contains replacements, they are all of the `placeholder` variety, so must be re-substituted in `postPatch`.
