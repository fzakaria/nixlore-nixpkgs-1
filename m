From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: split library and GUI
Date: Fri, 16 May 2025 20:42:59 +0000
Message-ID: <407308.rc2093655961@nixpkgs.nixlore.dev>
In-Reply-To: <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
References: <407308@nixpkgs.nixlore.dev> <407308.patch.c866bcb72751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407308#discussion_r2093655961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
> @@ -49,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> -  cmakeFlags = [ (lib.cmakeBool "ZINT_QT6" true) ];
> +  cmakeFlags = [ (lib.cmakeBool "ZINT_QT6" withGUI) ];

Actually, running the build, it will print ton of warnings:

```suggestion
  cmakeFlags =
    [
      (lib.cmakeBool "ZINT_USE_QT" withGUI)
    ]
    ++ lib.optionals withGUI [
      (lib.cmakeBool "ZINT_QT6" true) # do not use Qt 5
    ];
```
