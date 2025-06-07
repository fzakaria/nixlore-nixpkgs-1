From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sat, 07 Jun 2025 11:42:41 +0000
Message-ID: <410737.rc2133771045@nixpkgs.nixlore.dev>
In-Reply-To: <410737.rc2133757022@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.rc2133757022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2133771045
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-emoji-wayland/package.nix b/pkgs/by-name/ro/rofi-emoji-wayland/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  wl-clipboard,
> +  wtype,
> +}:
> +
> +(rofi-emoji.override {
> +  rofi-unwrapped = rofi-wayland-unwrapped;
> +  xclip = wl-clipboard;
> +  xdotool = wtype;

Oh, *both* X11 and Wayland, I missed that. Ight, I'll keep the original boolean toggles then.

Btw, why not use v4 source for both? Or did you remove X11 support from there?
