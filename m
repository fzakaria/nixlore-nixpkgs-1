From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencv: fix `!= "x86_64-darwin"` check; also use `lib.systems.equals`
Date: Fri, 02 May 2025 23:10:41 +0000
Message-ID: <403629.rc2072228740@nixpkgs.nixlore.dev>
In-Reply-To: <403629.patch.4d9dcf7ac28d@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev> <403629.patch.4d9dcf7ac28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629#discussion_r2072228740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -454,7 +456,8 @@ effectiveStdenv.mkDerivation {
>          pythonPackages.wheel
>          pythonPackages.setuptools
>        ]
> -      ++ optionals (effectiveStdenv.hostPlatform == effectiveStdenv.buildPlatform) [
> +      # FIXME: Do we actually want `equals`, or should we use `canExec`?
> +      ++ optionals (sysEquals effectiveStdenv.hostPlatform effectiveStdenv.buildPlatform) [

That probably should be canExec
