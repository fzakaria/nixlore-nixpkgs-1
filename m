From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 05 Nov 2024 10:48:43 +0000
Message-ID: <318552.rc1829137892@nixpkgs.nixlore.dev>
In-Reply-To: <318552.patch.0e13698eed48@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.patch.0e13698eed48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1829137892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/package.nix b/pkgs/by-name/do/doomsday-engine/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      qt5.qtbase
> +      qt5.qtx11extras
> +      xorg.libXrandr
> +      xorg.libXxf86vm
> +    ]
> +    # Depend on QTKit directly to mark the package as broken on aarch64-darwin
> +    # See https://github.com/NixOS/nixpkgs/pull/318552#issuecomment-2157550507
> +    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple-sdk.frameworks.QTKit;

```suggestion
    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.QTKit;
```
