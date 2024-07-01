From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Mon, 01 Jul 2024 11:32:04 +0000
Message-ID: <320122.rc1660911390@nixpkgs.nixlore.dev>
In-Reply-To: <320122.rc1650096412@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev> <320122.rc1650096412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#discussion_r1660911390
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -144,9 +16,23 @@ llvmPackages_17.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      matteopacini
> +    ];
>      mainProgram = "pcsx2-qt";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
> +    sourceProvenance =
> +      lib.optional stdenv.isDarwin sourceTypes.binaryNativeCode
> +      ++ lib.optional stdenv.isLinux sourceTypes.fromSource;

Don't really have an opinion on where to put the attribute, whatever works is fine.

However, packages that are pretty much just fetching a binary usually set `hydraPlatforms = []` because binaries don't really add value to the cache. In this case that would have to be `hydraPlatforms = lib.platforms.linux` or a different list as long as it excludes the Darwins.
