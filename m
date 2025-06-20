From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: configEnv: Fix for cross
Date: Fri, 20 Jun 2025 13:19:15 +0000
Message-ID: <417757.rc2158973890@nixpkgs.nixlore.dev>
In-Reply-To: <417757.patch.984615b18a12@nixpkgs.nixlore.dev>
References: <417757@nixpkgs.nixlore.dev> <417757.patch.984615b18a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417757#discussion_r2158973890
X-GitHub-Login: K900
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

Can't this be `pkgsBuildBuild` then?
