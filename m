From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Wed, 02 Apr 2025 07:38:54 +0000
Message-ID: <395147.rc2024251899@nixpkgs.nixlore.dev>
In-Reply-To: <395147.patch.16c5b797a929@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev> <395147.patch.16c5b797a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#discussion_r2024251899
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -66,6 +53,9 @@ let
>      };
>  in
>  rec {
> +  # No explicit dependency on Nix, as these can be used inside builders,
> +  # and thus will cause dependency loops. When used _outside_ builders,
> +  # we expect people to have a Nix implementation available ambiently.

Only `nix-prefetch-git` can be used.
Though we can keep the comment in this place, it's fine.
