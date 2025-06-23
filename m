From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: overhaul derivation, move to pkgs/by-name
Date: Mon, 23 Jun 2025 10:11:05 +0000
Message-ID: <418563.rc2161232110@nixpkgs.nixlore.dev>
In-Reply-To: <418563.patch.106ba85d7120@nixpkgs.nixlore.dev>
References: <418563@nixpkgs.nixlore.dev> <418563.patch.106ba85d7120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418563#discussion_r2161232110
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-decoder/package.nix b/pkgs/by-name/gn/gnome-decoder/package.nix
> @@ -74,24 +62,31 @@ clangStdenv.mkDerivation rec {
> [...]
> -    gstreamer
> -    gst-plugins-base
> -    gst-plugins-bad
> -    gst-plugins-good
> -    gst-plugins-rs # for gtk4paintablesink
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    (gst_all_1.gst-plugins-bad.override { enableZbar = true; })

Does it really require zbar? Last time I tried I didn't notice any functionality breakage
