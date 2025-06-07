From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sat, 07 Jun 2025 11:11:36 +0000
Message-ID: <410737.rc2133757022@nixpkgs.nixlore.dev>
In-Reply-To: <410737.r2907281022@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.r2907281022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2133757022
X-GitHub-Login: Mange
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

This looks really strange to me, especially if you want to have both X11 and Wayland support at the same time.

Not sure what else we could do about it, unless we provide something like an `additionalPackages` list, but I'm not sure how idiomatic something like that would be.
