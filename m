From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 13:25:46 +0000
Message-ID: <325541.rc1695240240@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.bdc0e7deaa69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1695240240
X-GitHub-Login: Radvendii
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

Isn't this what `wrapGAppsNoGuiHook` is supposed to do? I'm a bit confused why you have both. And, for that matter, how you got it working without `dontWrapGApps = true;`, since for me that conflicted with the normal python wrapper.

Though to be honest I'm not sure I ever tested running `weblate` directly. Is it a problem that the only NixOS test we're running runs it in a completely different way? There seem to be enough differences that if we're not testing running it directly, that's bound to be broken.
