From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Fri, 13 Jun 2025 17:28:57 +0000
Message-ID: <416236.rc2145593523@nixpkgs.nixlore.dev>
In-Reply-To: <416236.rc2145022490@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.rc2145022490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2145593523
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -263,22 +264,31 @@ let
> [...]
> +          ) innerArgs;
> +
> +          inherit tests;
> +        }
> +        // lib.optionalAttrs (kernelModuleAttribute != "zfs_unstable") {
> +          updateScript = nix-update-script {
> +            extraArgs = [
> +              "--version-regex=^zfs-(${lib.versions.major version}\\.${lib.versions.minor version}\\.[0-9]+)"

Also as a singular data point, I used this updater to do the update, and it did not pick up the older 2.2.99. I think nix-update only fetches a page or two of releases/tags, and favors newest by time anyway.
