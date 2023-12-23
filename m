From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Sat, 23 Dec 2023 00:11:16 +0000
Message-ID: <275391.rc1435403798@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435388715@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435403798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glide-media-player/package.nix b/pkgs/by-name/gl/glide-media-player/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  # FIXME: gst-plugins-good missing libsoup breaks streaming
> +  # (https://github.com/nixos/nixpkgs/issues/271960)
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${
> +      lib.makeLibraryPath [ libsoup_3 ]
> +    }")
> +  '';

this seems like an unreasonable request -- there is an issue to fix this https://github.com/NixOS/nixpkgs/issues/271960 but no one has yet come up with a reasonable solution. the base issue is that dlopen searches the rpath of the calling shared object. given gstreamer uses g_module_open which is a glib function, the issue is that dlopen is called by glib/libgmodule.so, so to fix this you are requesting that the glib code be updated, which is unreasonable.
