From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Wed, 31 Jul 2024 01:49:54 +0000
Message-ID: <330303.rc1697791724@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1697649397@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1697649397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1697791724
X-GitHub-Login: fidgetingbits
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

A lot of the functions are aliased into lib. You can use noogle.dev to check if a function is aliased, for example see the bottom list of aliases for optional:

https://noogle.dev/f/lib/lists/optional
