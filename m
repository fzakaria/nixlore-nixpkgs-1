From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: 1.00 -> 1.00-unstable-2025-03-18
Date: Thu, 24 Apr 2025 17:53:22 +0000
Message-ID: <400962.rc2058958868@nixpkgs.nixlore.dev>
In-Reply-To: <400962.patch.0171c125c046@nixpkgs.nixlore.dev>
References: <400962@nixpkgs.nixlore.dev> <400962.patch.0171c125c046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400962#discussion_r2058958868
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
> @@ -44,6 +45,15 @@ python3.pkgs.buildPythonApplication {
> [...]
>    '';
>  
> +  passthru = {
> +    # for the updater
> +    src = main_src;
> +    updateScript = unstableGitUpdater {
> +      tagPrefix = "v";
> +      url = "https://github.com/singularity/singularity.git";

you set `passthru.src`, so `url` is redundant (it defaults to `src.gitRepoUrl`)
