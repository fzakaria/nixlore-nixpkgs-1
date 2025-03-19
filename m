From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Wed, 19 Mar 2025 18:54:48 +0000
Message-ID: <389259.rc2004047160@nixpkgs.nixlore.dev>
In-Reply-To: <389259.patch.eea56c4c0845@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.patch.eea56c4c0845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r2004047160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/streamcontroller.nix b/nixos/modules/programs/streamcontroller.nix
> @@ -10,7 +10,14 @@ in
>  {
>    options.programs.streamcontroller = {
>      enable = lib.mkEnableOption "StreamController";
> -    package = lib.mkPackageOption pkgs "streamcontroller" { default = [ "streamcontroller" ]; };
> +    package = lib.mkOption {
> +      default = pkgs.streamcontroller.override { isKde = config.services.desktopManager.plasma6.enable; };
> +      defaultText = "pkgs.streamcontroller";

```suggestion
      defaultText = lib.literalExpression "pkgs.streamcontroller";
```
