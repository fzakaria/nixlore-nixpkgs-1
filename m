From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 29 Mar 2024 11:57:10 +0000
Message-ID: <287609.rc1544430641@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1544403275@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1544403275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1544430641
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,437 @@
> [...]
> +  mkProxyPackage =
> +    name: env:
> +    stdenvNoCC.mkDerivation {
> +      inherit name;
> +
> +      inherit (env) outputs replacements sourceOutputs;
> +
> +      # Take advantage of the fact that replacements and sourceOutPaths will be passed

Good catch. I originally called the variable `sourceOutPaths` but switched it because `sourceOutputs` read better in the build script.
