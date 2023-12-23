From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Sat, 23 Dec 2023 06:02:45 +0000
Message-ID: <275391.rc1435495055@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435388715@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435495055
X-GitHub-Login: Aleksanaa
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

> Can you rather change this in gst-plugins-good and target staging? Using LD_LIBRARY_PATH is generally a bad solution and should be avoided as much as possible

I have no idea... I don't really use this kind of feature and I'm not very familiar with gstreamer.
