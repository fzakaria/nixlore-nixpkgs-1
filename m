From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libgudev: fix build
Date: Tue, 07 May 2024 13:54:41 +0000
Message-ID: <309837.rc1592529025@nixpkgs.nixlore.dev>
In-Reply-To: <309837.patch.b63410d80165@nixpkgs.nixlore.dev>
References: <309837@nixpkgs.nixlore.dev> <309837.patch.b63410d80165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309837#discussion_r1592529025
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -9,6 +9,8 @@
>  , gnome
>  , vala
>  , gobject-introspection
> +, buildPackages
> +, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
>  , glibcLocales
>  , umockdev

```suggestion
, glibcLocales
, umockdev
, gnome
, vala
, gobject-introspection
, buildPackages
, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
```
