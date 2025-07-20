From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: migrate to by-name
Date: Sun, 20 Jul 2025 17:13:50 +0000
Message-ID: <425429.rc2217891199@nixpkgs.nixlore.dev>
In-Reply-To: <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev> <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429#discussion_r2217891199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
> @@ -75,20 +56,20 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DENABLE_RELEASE=ON"
>      "-DENABLE_FFMPEG=ON"
>      "-DENABLE_OPENGL=ON"
> -    "-DENABLE_QT6_LIBS=${if lib.versionAtLeast qtbase.version "6.0" then "ON" else "OFF"}"
> +    "-DENABLE_QT6_LIBS=OFF"

```suggestion
    (lib.strings.cmakeBool "ENABLE_QT6_LIBS" withQt6)
```
