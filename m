From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Tue, 11 Mar 2025 08:50:15 +0000
Message-ID: <388902.rc1988716515@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2673441776@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2673441776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r1988716515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
> @@ -68,18 +69,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gsettings-desktop-schemas
> -    systemd
> -    libepoxy
> +  buildInputs =
> +    [
> +      glib
> +      gtk3
> +      libICE

Looking at https://gitlab.gnome.org/GNOME/gnome-session/-/merge_requests/109/diffs#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa_86_88, we can probably also get rid of libice.
Maybe others https://gitlab.gnome.org/GNOME/gnome-session/-/commit/5c037aece4e8610358fd53d0240d8f0cb32d83f2
