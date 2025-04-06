From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 20:03:10 +0000
Message-ID: <395906.rc2030250421@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030246797@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030250421
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -31,50 +18,76 @@ buildGoModule rec {
>      hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
>    };
>  
> +  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
> +
> +  # For patchShebangs.
> +  buildInputs = [ bash ];

https://gitlab.com/search?search=lang%3Abash&nav_source=navbar&project_id=250833&group_id=9970&search_code=true&repository_ref=main&page=1

Seems like the original `buildInputs` is the wrong closure.
