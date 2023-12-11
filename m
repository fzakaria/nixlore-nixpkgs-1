From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.32.3 -> 0.33.1
Date: Mon, 11 Dec 2023 19:03:31 +0000
Message-ID: <272333.rc1423004725@nixpkgs.nixlore.dev>
In-Reply-To: <272333.patch.8f0306ff41ed@nixpkgs.nixlore.dev>
References: <272333@nixpkgs.nixlore.dev> <272333.patch.8f0306ff41ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272333#discussion_r1423004725
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -28,26 +29,37 @@
> [...]
>    # deprecated flags
>  , nvidiaPatches ? false
>  , hidpiXWayland ? false
> +, enableNvidiaPatches ? false
>  }:
> -assert lib.assertMsg (!nvidiaPatches) "The option `nvidiaPatches` has been renamed `enableNvidiaPatches`";
> +let
> +  # NOTE: remove after https://github.com/NixOS/nixpkgs/pull/269129 reaches master

2.4.118 is now is master
