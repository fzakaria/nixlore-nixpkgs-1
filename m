From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Thu, 02 May 2024 14:13:08 +0000
Message-ID: <308475.rc1587712188@nixpkgs.nixlore.dev>
In-Reply-To: <308475.rc1587308717@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.rc1587308717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1587712188
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -694,7 +647,7 @@ in
>        [ xorg.xorgserver.out
>          xorg.xrandr
>          xorg.xrdb
> -        xorg.setxkbmap
> +        xorg.setxkbmap # TODO: does this work under wayland?

When i run that blindly against a wayland session it prints 

```log
[nix-shell:~]$ setxkbmap 
WARNING: Running setxkbmap against an Xwayland server
```

so i kind of assume that its mean as xserver only, possibly we could add it when enabling xwayland (but dont know it that make sense).
