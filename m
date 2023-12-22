From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Fri, 22 Dec 2023 15:36:26 +0000
Message-ID: <276032.rc1435167497@nixpkgs.nixlore.dev>
In-Reply-To: <276032.rc1435148955@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.rc1435148955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435167497
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
>  , pkg-config
>  , Security
> -}:
> +, testers
> +, tmux-sessionizer
> +}: let
>  
> -rustPlatform.buildRustPackage rec {

`rustPlatform.buildRustPackage` doesn't take a function, so you can't use the `finalAttrs` pattern with it.
