From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyaudiosync: init at 1.1.1
Date: Mon, 03 Jun 2024 16:58:47 +0000
Message-ID: <316606.rc1624782285@nixpkgs.nixlore.dev>
In-Reply-To: <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
References: <316606@nixpkgs.nixlore.dev> <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316606#discussion_r1624782285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    ]
> +    ++ lib.optionals isDarwin [
> +      ./0003-fix-darwin-app.patch
> +    ];
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook copyDesktopItems ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ]
    ++ lib.optional stdenv.isLinux copyDesktopItems;
```
