From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Sun, 24 Dec 2023 02:31:05 +0000
Message-ID: <275391.rc1435753588@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435388715@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435753588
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

I have a fix that should eliminate the workaround. https://github.com/NixOS/nixpkgs/pull/276408 if it gets merged I'll come back around and remove the workaround in this change.
