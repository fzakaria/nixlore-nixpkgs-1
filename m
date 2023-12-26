From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-term: init at unstable-2023-12-26
Date: Tue, 26 Dec 2023 20:02:36 +0000
Message-ID: <276959.rc1436596344@nixpkgs.nixlore.dev>
In-Reply-To: <276959.patch.81e068e51693@nixpkgs.nixlore.dev>
References: <276959@nixpkgs.nixlore.dev> <276959.patch.81e068e51693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276959#discussion_r1436596344
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    }/release/cosmic-term"
> +  ];
> +
> +  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
> +  postInstall = ''
> +    wrapProgram "$out/bin/${pname}" \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ xorg.libX11 ]}

You'll need to add two extra dependencies to LD_LIBRARY_PATH because winit dlopens them on wayland:
```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ xorg.libX11 wayland libxkbcommon ]}
```

BTW, since cosmic-epoch is wayland-only, do we still need to keep X11?
