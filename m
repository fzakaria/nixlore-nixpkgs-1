From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glide-media-player: init at 0.6.1
Date: Sat, 23 Dec 2023 01:32:15 +0000
Message-ID: <275391.rc1435426773@nixpkgs.nixlore.dev>
In-Reply-To: <275391.rc1435388715@nixpkgs.nixlore.dev>
References: <275391@nixpkgs.nixlore.dev> <275391.rc1435388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275391#discussion_r1435426773
X-GitHub-Login: SuperSandro2000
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

The issue is a bit misleading. The fix is not as simple as just adding libsoup to gst-plugins-good which the issues especially from the first comments suggests.

This means that the comment and the issue title should be updated to better reflect this otherwise the next person is thinking the same thing as me.
