From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: Add optional wayland support
Date: Fri, 12 Jul 2024 14:56:11 +0000
Message-ID: <324217.rc1676063355@nixpkgs.nixlore.dev>
In-Reply-To: <324217.patch.a04d89c8140b@nixpkgs.nixlore.dev>
References: <324217@nixpkgs.nixlore.dev> <324217.patch.a04d89c8140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324217#discussion_r1676063355
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -43,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      makeWrapper
>      qt5.wrapQtAppsHook
> -  ];
> +  ] ++ lib.optional enableWayland extra-cmake-modules;

```suggestion
  ] ++ lib.optionals enableWayland [ extra-cmake-modules wayland-scanner ];
```

https://github.com/86Box/86Box/blob/c728f6cbf59735196e0ef69be514583c915e1d72/src/qt/CMakeLists.txt#L414

The reason it's working without this is that `strictDeps` isn't enabled
