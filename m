From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Wed, 21 Aug 2024 00:39:14 +0000
Message-ID: <335188.rc1724137021@nixpkgs.nixlore.dev>
In-Reply-To: <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1724137021
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  installPhase = ''
> +    for theme in XCursor-Pro-{${lib.concatStringsSep "," variants}}; do
> +      mkdir -p $out/share/icons/$theme/cursors
> +      cp -a $theme/cursors/* $out/share/icons/$theme/cursors/
> +      install -m644 $theme/index.theme $out/share/icons/$theme/index.theme
> +    done
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    for theme in XCursor-Pro-{${lib.concatStringsSep "," variants}}; do
      mkdir -p $out/share/icons/$theme/cursors
      cp -a $theme/cursors/* $out/share/icons/$theme/cursors/
      install -m644 $theme/index.theme $out/share/icons/$theme/index.theme
    done
    runHook postInstall
  '';
```

The `installPhase` should call the pre- and post-install hooks.
