From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: fix splicing
Date: Thu, 09 Nov 2023 02:13:58 +0000
Message-ID: <264903.rc1387403176@nixpkgs.nixlore.dev>
In-Reply-To: <264903.patch.bd02bf1ea341@nixpkgs.nixlore.dev>
References: <264903@nixpkgs.nixlore.dev> <264903.patch.bd02bf1ea341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264903#discussion_r1387403176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -318,20 +311,20 @@ let
> [...]
>  
> -      wrapQtAppsHook = makeSetupHook {
> +      wrapQtAppsHook = callPackage ({ makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook {
>          name = "wrap-qt5-apps-hook";
> -        propagatedBuildInputs = [ self.qtbase.dev buildPackages.makeBinaryWrapper ]
> -          ++ lib.optional stdenv.isLinux self.qtwayland.dev;
> -      } ../hooks/wrap-qt-apps-hook.sh;
> +        propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]

Something still isn't right here.

- https://github.com/NixOS/nixpkgs/pull/266375
