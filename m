From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 20:05:19 +0000
Message-ID: <395906.rc2030252102@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030246797@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030252102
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

Actually it might be in `buildInputs` because of the `fix-shell-path` patch.

https://github.com/NixOS/nixpkgs/blob/0f1a7dd1df5b68e7e39c2c47fdaae214d0108a47/pkgs/by-name/gi/gitlab-runner/fix-shell-path.patch

The executable isn't being wrapped to append to `PATH` though.
