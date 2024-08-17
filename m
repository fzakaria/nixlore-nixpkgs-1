From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/graphical-desktop: add enable option, nixos/wayland-session: use graphical-desktop option and remove implicit defaults
Date: Sat, 17 Aug 2024 20:58:49 +0000
Message-ID: <335115.rc1720833453@nixpkgs.nixlore.dev>
In-Reply-To: <335115.patch.57507a521a6e@nixpkgs.nixlore.dev>
References: <335115@nixpkgs.nixlore.dev> <335115.patch.57507a521a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335115#discussion_r1720833453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
> @@ -5,11 +5,20 @@
> [...]
> +  cfg = config.services.graphical-desktop;
>    xcfg = config.services.xserver;
>    dmcfg = config.services.displayManager;
>  in
>  {
> -  config = lib.mkIf (xcfg.enable || dmcfg.enable) {
> +  options = {
> +    services.graphical-desktop = lib.mkEnableOption "bits and pieces required for a graphical desktop session." // {

```suggestion
    services.graphical-desktop = lib.mkEnableOption "bits and pieces required for a graphical desktop session" // {
```
