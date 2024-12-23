From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Mon, 23 Dec 2024 11:04:04 +0000
Message-ID: <360662.rc1895616839@nixpkgs.nixlore.dev>
In-Reply-To: <360662.rc1895170797@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.rc1895170797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1895616839
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +    mkdir -p $out/lib/translations
> +    ln -s $out/translations/qtwebengine_locales $out/lib/translations/qtwebengine_locales
> +
> +    runHook postInstall
> +  '';
> +
> +  # set LP_NUM_THREADS limit the number of cores used by rendering
> +  # set XDG_SESSION_TYPE; set EGL_PLATFORM; unset WAYLAND_DISPLAY getting border shadows to work

> Isn't that forcing xwayland?

It is unfortunately quite common for Tencent's proprietary apps to not support Wayland natively, since they frankly just don't care about ever supporting it. (I think the install script even directly says it will crash under Wayland)
