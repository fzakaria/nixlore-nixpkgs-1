From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: init at 1.0.16
Date: Sat, 17 May 2025 15:46:19 +0000
Message-ID: <380761.rc2094152607@nixpkgs.nixlore.dev>
In-Reply-To: <380761.rc2094033721@nixpkgs.nixlore.dev>
References: <380761@nixpkgs.nixlore.dev> <380761.rc2094033721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380761#discussion_r2094152607
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +        # for X11
> +        libX11
> +        libXcursor
> +        libXi
> +
> +        # for wayland
> +        wayland
> +      ]

I *could* do that (and will soon)
However, even if I didn't do it, people could just extend `postFixup` with an additional `patchelf --add-rpath` call.

Or they can set `LD_LIBRARY_PATH` temporarily.
