From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 19:52:28 +0000
Message-ID: <395906.rc2030246797@nixpkgs.nixlore.dev>
In-Reply-To: <395906.patch.89933df82694@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.patch.89933df82694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030246797
X-GitHub-Login: drupol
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

Shouldn't it be in `nativeBuildInputs`?
