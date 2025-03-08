From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtile: package option ignored
Date: Sat, 08 Mar 2025 23:16:13 +0000
Message-ID: <380376.rc1986173335@nixpkgs.nixlore.dev>
In-Reply-To: <380376.patch.bb4c60319213@nixpkgs.nixlore.dev>
References: <380376@nixpkgs.nixlore.dev> <380376.patch.bb4c60319213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380376#discussion_r1986173335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -14,7 +14,7 @@ in
>    options.services.xserver.windowManager.qtile = {
>      enable = mkEnableOption "qtile";
>  
> -    package = mkPackageOption pkgs "qtile-unwrapped" { };
> +    package = mkPackageOption pkgs "qtile" { };

```suggestion
    package = mkPackageOption pkgs [ "python3Packages" "qtile" ] { };
```
