From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Wed, 30 Oct 2024 12:15:39 +0000
Message-ID: <351699.rc1822500675@nixpkgs.nixlore.dev>
In-Reply-To: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r1822500675
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  # Build the nix state at /nix/var/nix for the image
> +  #
> +  # This does two things:
> +  # (1) Setup the initial profile
> +  # (2) Create an initial Nix DB so that the nix tools work
> +  nixState = pkgs.runCommand "nix-state" { nativeBuildInputs = [ pkgs.buildPackages.nix ]; } ''

Do we need the `buildPackages` ? I thought `nativeBuildInputs` rewrites this for us
