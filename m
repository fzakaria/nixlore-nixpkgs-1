From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.19, refactor
Date: Fri, 12 Jan 2024 10:09:36 +0000
Message-ID: <280465.rc1450179606@nixpkgs.nixlore.dev>
In-Reply-To: <280465.patch.a1aae1ffb164@nixpkgs.nixlore.dev>
References: <280465@nixpkgs.nixlore.dev> <280465.patch.a1aae1ffb164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280465#discussion_r1450179606
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1812,7 +1812,13 @@ with pkgs;
> [...]
> +    enableExecutable = true;
> +    enableWsi = false;
> +  };
> +
> +  gamescope-wsi = callPackage ../applications/window-managers/gamescope {
> +    enableExecutable = false;
> +    enableWsi = true;
>    };

I think we should pin `wlroots_0_17` here
