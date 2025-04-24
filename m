From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: 1.00 -> 1.00-unstable-2025-03-18
Date: Thu, 24 Apr 2025 20:08:25 +0000
Message-ID: <400962.rc2059151975@nixpkgs.nixlore.dev>
In-Reply-To: <400962.rc2058958868@nixpkgs.nixlore.dev>
References: <400962@nixpkgs.nixlore.dev> <400962.rc2058958868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400962#discussion_r2059151975
X-GitHub-Login: trofi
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

Oh, that's handy! Dropped the `url`.
