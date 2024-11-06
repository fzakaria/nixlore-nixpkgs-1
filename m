From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 06 Nov 2024 19:34:46 +0000
Message-ID: <352419.rc1831605766@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1831605766
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -185,10 +185,31 @@ let
> [...]
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, runCommand, qtwayland, qtbase }:
> +          let
> +            onlyPlugins = drv: (runCommand "${drv.__spliced.targetTarget.name or drv.name}-only-plugins" { } ''
> +                mkdir -p "$out/lib/qt-6"
> +                ln -s "${drv.__spliced.targetTarget or drv}/lib/qt-6/plugins" "$out/lib/qt-6/plugins"
> +                ln -s "${drv.__spliced.targetTarget or drv}/lib/qt-6/qml" "$out/lib/qt-6/plugins"

Wrong path here, can also use `qtbase.qtPluginPrefix`/`qtbase.qtQmlPrefix` to avoid duplicating.
