From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Mon, 27 Jan 2025 13:03:03 +0000
Message-ID: <334984.rc1930494670@nixpkgs.nixlore.dev>
In-Reply-To: <334984.patch.526197eff987@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.patch.526197eff987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1930494670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  in ''
> +    cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
> +    chmod +x ./contents/pyext.py
> +    PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py
> +    substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${
> +      placeholder "out"
> +    }
> +  '';

```suggestion
  postInstall = ''
    cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
    chmod +x ./contents/pyext.py
    patchShebangs --build ./contents/pyext.py
    substituteInPlace ./contents/ui/Pyext.qml \
      --replace-fail NIX_STORE_PACKAGE_PATH ${placeholder "out"}
    cd -
  '';
```
