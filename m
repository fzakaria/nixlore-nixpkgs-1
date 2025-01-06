From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 09:16:43 +0000
Message-ID: <371337.rc1903889018@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1903889018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -24,7 +24,10 @@
>    testBuildFailure = drv: drv.overrideAttrs (orig: {
>      builder = buildPackages.bash;
>      args = [
> -      (replaceVars ./expect-failure.sh { coreutils = buildPackages.coreutils; })
> +      (replaceVars ./expect-failure.sh {
> +        coreutils = buildPackages.coreutils;
> +        structuredAttrs = orig.__structuredAttrs or false;
> +      })

I don't like the passing of `structuredAttrs` like this here.
