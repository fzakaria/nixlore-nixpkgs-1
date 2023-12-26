From: "Nexushunter" <Nexushunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-term: init at unstable-2023-12-26
Date: Tue, 26 Dec 2023 20:07:29 +0000
Message-ID: <276959.rc1436597617@nixpkgs.nixlore.dev>
In-Reply-To: <276959.rc1436596344@nixpkgs.nixlore.dev>
References: <276959@nixpkgs.nixlore.dev> <276959.rc1436596344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276959#discussion_r1436597617
X-GitHub-Login: Nexushunter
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

I agree, X11 should be dropped where possible or XWayland should be used if X11 compatibility is needed 🤔 (I wasn't aware that it was Wayland only)
