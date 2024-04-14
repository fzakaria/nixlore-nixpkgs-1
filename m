From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livi: init at 0.0.6
Date: Sun, 14 Apr 2024 10:07:15 +0000
Message-ID: <295711.rc1564605388@nixpkgs.nixlore.dev>
In-Reply-To: <295711.rc1564501207@nixpkgs.nixlore.dev>
References: <295711@nixpkgs.nixlore.dev> <295711.rc1564501207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295711#discussion_r1564605388
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook4
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-good

I should admit that I mostly go by feel. Packages that are used at build time should go in `nativeBuildInputs`, and packages that are linked or called at runtime should go in `buildInputs`. If you want a very accurate representation, you can add `strictDeps = true` to this package (recommended), in this way if you don't do it correctly, you'll fail to build.
