From: "Mange" <Mange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 08 Jun 2025 12:22:13 +0000
Message-ID: <410737.rc2134668733@nixpkgs.nixlore.dev>
In-Reply-To: <410737.rc2133757022@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.rc2133757022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2134668733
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

I provided both the v3 and V4 version depending on which version of Rofi was being used, as they had a breaking change in a patch release (and also a few years between releases, making s lot of people using the latest master nightly).

The Wayland forks were all on V4 by that point so I never needed to publish a v3 for them AFAIK.

Rofi has released two versions now since then, so perhaps we could scrap the v3 version altogether.
