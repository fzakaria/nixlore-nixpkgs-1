From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Wed, 31 Jul 2024 14:44:30 +0000
Message-ID: <330303.rc1698645894@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1697649397@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1697649397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1698645894
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -73,31 +86,48 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    # autoPatchelfHook only searches for *.so and *.so.*, and won't find *.hexpluglib
>    # however, we will append to RUNPATH ourselves
> -  autoPatchelfIgnoreMissingDeps = [ "*.hexpluglib" ];
> -  appendRunpaths = [
> +  autoPatchelfIgnoreMissingDeps = lib.lists.optional stdenv.isLinux [ "*.hexpluglib" ];
> +  appendRunpaths = lib.lists.optional stdenv.isLinux [

Bookmarked!
