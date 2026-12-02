From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: migrate to by-name, use finalAttrs, inline let bindings
Date: Wed, 02 Dec 2026 14:50:26 +0000
Message-ID: <591381.rc4771406206@nixpkgs.nixlore.dev>
In-Reply-To: <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev> <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381#discussion_r4771406206
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202145026.7fiXJxtIg7DGNi3Ql0VIGNbqlp9dIcZ7dKxp-e8mHwk@z>

> diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix
> @@ -30,74 +30,69 @@
> [...]
>  
> -  squeakVersion = nullableOr args.squeakVersion or null "5.3-19459";
> -  squeakVersionSplit = builtins.split "-" squeakVersion;
> -  squeakVersionBase = elemAt squeakVersionSplit 0;
> -  squeakVersionBaseSplit = lib.splitVersion squeakVersionBase;
> -  squeakVersionMajor = elemAt squeakVersionBaseSplit 0;
> -  squeakVersionMinor = elemAt squeakVersionBaseSplit 1;
> +  squeakVersion = nullableOr (args.squeakVersion or null) "5.3-19459";

there is no way we actually need this many `null`'s per line right? why not move this up to the inputs? there must be a cleaner way to do this.
