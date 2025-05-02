From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencv: fix `!= "x86_64-darwin"` check; also use `lib.systems.equals`
Date: Fri, 02 May 2025 23:17:35 +0000
Message-ID: <403629.rc2072231161@nixpkgs.nixlore.dev>
In-Reply-To: <403629.patch.4d9dcf7ac28d@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev> <403629.patch.4d9dcf7ac28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629#discussion_r2072231161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -628,7 +631,8 @@ effectiveStdenv.mkDerivation {
>          withIpp = opencv4.override { enableIpp = true; };
>        }
>        // optionalAttrs (!enablePython) { pythonEnabled = pythonPackages.opencv4; }
> -      // optionalAttrs (effectiveStdenv.buildPlatform != "x86_64-darwin") {
> +      # FIXME: is !(isx86_64 && isDarwin) correct, or should it be more general, like !isDarwin ?

Maybe https://github.com/NixOS/nixpkgs/pull/208351 can answer that?
