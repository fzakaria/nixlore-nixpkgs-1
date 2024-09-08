From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Sun, 08 Sep 2024 16:55:21 +0000
Message-ID: <339705.rc1749294884@nixpkgs.nixlore.dev>
In-Reply-To: <339705.patch.657bb5c4244c@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev> <339705.patch.657bb5c4244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#discussion_r1749294884
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -111,8 +116,19 @@ let
> [...]
> +              libsoup_3
> +              mesa
> +              mpv-unwrapped
> +              webkitgtk_4_1
> +            ]
> +          } \
> +          --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]} \
> +          --set LIBGL_ALWAYS_SOFTWARE 1

For me, only `mpv-unwrapped` is needed inside `makeLibraryPath`'s list.

Also, `LIBGL_ALWAYS_SOFTWARE` doesn't seem to be needed for me...
Is this perhaps some X11/wayland difference? (I'm using X11)
