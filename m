From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: use given package for dockerCompat
Date: Sat, 20 Jul 2024 20:54:16 +0000
Message-ID: <267321.rc1685534440@nixpkgs.nixlore.dev>
In-Reply-To: <267321.patch.8db78126318e@nixpkgs.nixlore.dev>
References: <267321@nixpkgs.nixlore.dev> <267321.patch.8db78126318e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267321#discussion_r1685534440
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

`cfg.package` is already Podman by default, or was this required to get it to eval?

```suggestion
  podmanPackage = (cfg.package.override {
```
