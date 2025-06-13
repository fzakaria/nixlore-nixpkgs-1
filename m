From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Fri, 13 Jun 2025 17:27:49 +0000
Message-ID: <416236.rc2145589299@nixpkgs.nixlore.dev>
In-Reply-To: <416236.rc2145022490@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.rc2145022490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2145589299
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

I think it can/does use tags as well. Looking through the previous tags, I'm not sure if this will be a problem in practice. Upstream seems to tag x.x.99 during the RC cycle, for whatever reason, and since this logic is pinned to only stable releases and matching versions, I don't suspect problems. I suggest we merge as-is, and if the bot messes up a PR we can address then. Thoughts?
