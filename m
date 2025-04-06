From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 20:41:21 +0000
Message-ID: <395906.rc2030265059@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030246797@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030246797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030265059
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

https://github.com/NixOS/nixpkgs/commit/335865b9437cc5b382ac0498fb1e688569ff77b6

Shouldn't matter given this is a dynamic runtime thing controlled by the runner config file.

https://docs.gitlab.com/runner/configuration/advanced-configuration#the-shells

If someone is using the shell executor, they should put the shell on `PATH` for the `gitlab-runner` process (whether it be manual invoke or a systemd unit).
