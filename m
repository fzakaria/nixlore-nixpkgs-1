From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: configEnv: Fix for cross
Date: Sat, 21 Jun 2025 08:10:09 +0000
Message-ID: <417757.rc2159974094@nixpkgs.nixlore.dev>
In-Reply-To: <417757.rc2158973890@nixpkgs.nixlore.dev>
References: <417757@nixpkgs.nixlore.dev> <417757.rc2158973890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417757#discussion_r2159974094
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -317,9 +317,9 @@ let
> [...]
>              # nix-shell '<nixpkgs>' -A linux.configEnv --command 'make nconfig'
>              configEnv = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
> -              nativeBuildInputs =
> -                previousAttrs.nativeBuildInputs or [ ]
> -                ++ (with buildPackages; [
> +              depsBuildBuild =
> +                previousAttrs.depsBuildBuild or [ ]
> +                ++ (with buildPackages.buildPackages; [

I've went through users of `buildLinux` and convinced myself that it can be just `pkgsBuildBuild`.

Also zero rebuilds on nixpkgs-review after changing to pkgsBuildBuild, so that's a good sign.
