From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 08 Jun 2025 17:31:59 +0000
Message-ID: <410737.rc2134780655@nixpkgs.nixlore.dev>
In-Reply-To: <410737.patch.4e40d43c4299@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.patch.4e40d43c4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2134780655
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-emoji/package.nix b/pkgs/by-name/ro/rofi-emoji/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  rofi-wayland-unwrapped,
> +  wl-clipboard,
> +  wtype,
> +
> +  nix-update-script,
> +}:
> +let
> +  rofi = if waylandSupport then rofi-wayland-unwrapped else rofi-unwrapped;

I'm using rofi-wayland by default, cuz it still works under X11 (in case someone wants to enable both X and WL tools)
