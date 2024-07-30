From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:57:53 +0000
Message-ID: <325541.rc1697649275@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695240240@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695240240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697649275
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +  GI_TYPELIB_PATH = lib.makeSearchPathOutput "out" "lib/girepository-1.0" [
> +    pango
> +    harfbuzz
> +    librsvg
> +    gdk-pixbuf
> +    glib
> +  ];
> +  makeWrapperArgs = [ "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\"" ];

This is actually redundant, so I removed the use of `wrapGappsNoGuiHook`. We need to specify `GI_TYPELIB_PATH` explicitly, so that we can expose it through `passthru`. That's the only reason. I added a comment to explain this.
