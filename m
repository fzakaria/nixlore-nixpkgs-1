From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: overhaul derivation, move to pkgs/by-name
Date: Mon, 23 Jun 2025 17:41:37 +0000
Message-ID: <418563.rc2162135260@nixpkgs.nixlore.dev>
In-Reply-To: <418563.rc2161232110@nixpkgs.nixlore.dev>
References: <418563@nixpkgs.nixlore.dev> <418563.rc2161232110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418563#discussion_r2162135260
X-GitHub-Login: ghost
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

Nope, it was replaced with rqrr[^1] in this commit[^2] and a gstreamer element was created for it. 

1. https://docs.rs/rqrr/latest/rqrr/
2. https://gitlab.gnome.org/World/decoder/-/commit/77b1fd51c6686f5637add888856e0bc2028f8f41
