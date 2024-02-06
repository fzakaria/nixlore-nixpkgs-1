From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Tue, 06 Feb 2024 16:02:43 +0000
Message-ID: <284085.rc1480097490@nixpkgs.nixlore.dev>
In-Reply-To: <284085.patch.ea8378fb8e5c@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev> <284085.patch.ea8378fb8e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#discussion_r1480097490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-browser/package.nix b/pkgs/by-name/th/thorium-browser/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    substituteInPlace $out/share/applications/thorium-browser.desktop \
> +      --replace /usr/bin $out/bin \
> +      --replace StartupWMClass=thorium StartupWMClass=thorium-browser \
> +      --replace Icon=thorium-browser Icon=$out/opt/chromium.org/thorium/product_logo_256.png
> +    addAutoPatchelfSearchPath $out/chromium.org/thorium
> +    addAutoPatchelfSearchPath $out/chromium.org/thorium/lib
> +    substituteInPlace $out/opt/chromium.org/thorium/thorium-browser \
> +      --replace 'export LD_LIBRARY_PATH' "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${lib.makeLibraryPath buildInputs}:$out/chromium.org/thorium:$out/chromium.org/thorium/lib"

Do we really need to set LD_LIBRARY_PATH to everything? Isn't autopatchelfHook taking care of this?
