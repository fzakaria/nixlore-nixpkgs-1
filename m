From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set systemd environment PATH only for versions < 0.41.2
Date: Wed, 26 Jun 2024 08:26:06 +0000
Message-ID: <322591.rc1654364850@nixpkgs.nixlore.dev>
In-Reply-To: <322591.rc1654352557@nixpkgs.nixlore.dev>
References: <322591@nixpkgs.nixlore.dev> <322591.rc1654352557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322591#discussion_r1654364850
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -38,12 +38,12 @@ in
>      xwayland.enable = lib.mkEnableOption "XWayland" // { default = true; };
>  
>      systemd.setPath.enable = lib.mkEnableOption null // {
> -      default = true;
> +      default = lib.versionOlder cfg.package.version "0.41.2";

I managed to build the manual by using 

```
      default = lib.versionOlder cfg.package.version "0.41.2";
      defaultText = "Hello World";
```

![image](https://github.com/NixOS/nixpkgs/assets/50095635/240b2551-b2cd-40ad-8645-3f506f6ebe09)

I assume default is not ignored and defaultText is only for the docs?
