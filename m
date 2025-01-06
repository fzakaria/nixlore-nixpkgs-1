From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 09:22:25 +0000
Message-ID: <371337.rc1903895572@nixpkgs.nixlore.dev>
In-Reply-To: <371337.rc1903889018@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.rc1903889018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1903895572
X-GitHub-Login: MattSturgeon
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

Agreed, but it isn't set by `NIX_ATTRS_SH_FILE`, so I needed this workaround. Maybe someone more familiar with stdenv has a better suggestion?
