From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 12:09:21 +0000
Message-ID: <354119.rc1842113936@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1842113936
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm0644 ./flatpak/com.adilhanney.saber.desktop $out/share/applications/com.adilhanney.saber.desktop
> +    install -Dm0644 ./assets/icon/icon.svg $out/share/icons/hicolor/scalable/apps/com.adilhanney.saber.svg
> +  '';
> +
> +  preFixup = ''
> +    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/${pname}/lib/lib*.so

Have you tried to use `autoPatchelfHook` instead of running `patchelf` manually?
