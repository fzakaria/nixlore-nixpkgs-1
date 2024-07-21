From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: use given package for dockerCompat
Date: Sun, 21 Jul 2024 21:21:36 +0000
Message-ID: <267321.rc1685814121@nixpkgs.nixlore.dev>
In-Reply-To: <267321.rc1685534440@nixpkgs.nixlore.dev>
References: <267321@nixpkgs.nixlore.dev> <267321.rc1685534440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267321#discussion_r1685814121
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -5,7 +5,7 @@ let
>  
>    inherit (lib) mkOption types;
>  
> -  podmanPackage = (pkgs.podman.override {
> +  podmanPackage = ((cfg.package or pkgs.podman).override {

Typo, sorry. Edited, does it make sense now?
