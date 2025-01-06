From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 10:23:15 +0000
Message-ID: <371337.rc1903974003@nixpkgs.nixlore.dev>
In-Reply-To: <371337.rc1903889018@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.rc1903889018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1903974003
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

I found the relevant impl in `setup.sh`, so I've managed to simplify this PR by adapting that: https://github.com/NixOS/nixpkgs/blob/a1ad5919e453255ea17fb2368113fd528ee4b29f/pkgs/stdenv/generic/setup.sh#L28-L57
