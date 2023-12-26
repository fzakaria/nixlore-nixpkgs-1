From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-term: init at unstable-2023-12-26
Date: Tue, 26 Dec 2023 20:17:01 +0000
Message-ID: <276959.rc1436600604@nixpkgs.nixlore.dev>
In-Reply-To: <276959.rc1436596344@nixpkgs.nixlore.dev>
References: <276959@nixpkgs.nixlore.dev> <276959.rc1436596344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276959#discussion_r1436600604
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

> I agree, X11 should be dropped where possible or XWayland should be used if X11 compatibility is needed 🤔 (I wasn't aware that it was Wayland only)

By wayland only, I mean that there's no X11 session anymore -- the session is wayland only. Xwayland still exists to keep backward compatibility.

> It builds without them is there a reason to add them?

It will give a `NoWaylandLib` error if you unset `DISPLAY`, since it tries to use `dlopen` to open the wayland library, which is not existent on NixOS.

To be able to find the library, you'll either to force linking like this:

https://github.com/NixOS/nixpkgs/blob/d1fcabefe1617c4dd295774692140b2018b9f9fc/pkgs/by-name/co/cosmic-panel/package.nix#L47C2-L53C7

or wrap with LD_LIBRARY_PATH including wayland.

> The X11 packages will need to stay there to keep it working on Xorg.

If you're using cosmic-term with cosmic-session, then there's no reason to keep X11. Although one could argue that they want to use cosmic tools on some other X11 DE, in which case yes the package needs to be kept.
