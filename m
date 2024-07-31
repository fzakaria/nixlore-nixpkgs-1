From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Wed, 31 Jul 2024 01:13:51 +0000
Message-ID: <330303.rc1697771442@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1697649397@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1697649397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1697771442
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

It was incorrect. Thanks for catching that!`optional` would have inserted the list inside another list.
However, I fail to understand how `optional` and `optionals` are accessible in the root `lib`.
From the [documentation](https://teu5us.github.io/nix-lib.html#list-manipulation-functions) they seem to belong to the `lists`  subattribute.
