From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Sat, 23 Dec 2023 02:36:28 +0000
Message-ID: <275391.rc1435443431@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435388715@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435443431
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

this was also already explained previously in this PR, https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435222327 and you made a similar comment in another PR which i also explained it to you https://github.com/NixOS/nixpkgs/pull/271975#discussion_r1418055980

regardless, getting gstreamer to work out of the box would be nice.
