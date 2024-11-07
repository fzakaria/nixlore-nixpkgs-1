From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 07 Nov 2024 19:57:47 +0000
Message-ID: <352419.rc1833281557@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1833281557
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -37,6 +38,15 @@ let
> [...]
> +
> +      onlyPluginsAndQml = drv: let
> +        drv' = drv.__spliced.targetTarget or drv;
> +        inherit (self.qtbase) qtPluginPrefix qtQmlPrefix;
> +      in (runCommand "${drv'.name}-only-plugins-qml" { } ''
> +          mkdir -p $(dirname "$out/${qtPluginPrefix}")
> +          test -d "${drv'}/${qtPluginPrefix}" && ln -s "${drv'}/${qtPluginPrefix}" "$out/${qtPluginPrefix}" || true
> +          test -d "${drv'}/${qtQmlPrefix}" && ln -s "${drv'}/${qtQmlPrefix}" "$out/${qtQmlPrefix}" || true

fixed dangling symlink in qtbase
