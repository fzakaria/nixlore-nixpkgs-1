From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: init
Date: Sun, 31 Mar 2024 14:58:28 +0000
Message-ID: <295452.rc1545710420@nixpkgs.nixlore.dev>
In-Reply-To: <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
References: <295452@nixpkgs.nixlore.dev> <295452.patch.f1019f971971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295452#discussion_r1545710420
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cfg = config.programs.appimage;
> +  finalPackage = cfg.package.override {extraPkgs = pkgs: cfg.extraPackages;};
> +in
> +
> +{
> +  options = {
> +    programs.appimage = {
> +      enable = lib.mkEnableOption (lib.mdDoc "appimage-run");

```suggestion
      enable = lib.mkEnableOption "appimage-run wrapper script for executing appimages on NixOS";
```
