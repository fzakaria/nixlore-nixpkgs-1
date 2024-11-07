From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 07 Nov 2024 07:16:27 +0000
Message-ID: <352419.rc1832167784@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1832167784
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -37,6 +38,12 @@ let
>          apple-sdk_15
>          (darwinMinVersionHook "12.0")
>        ];
> +
> +      onlyPluginsAndQml = drv: (runCommand "${drv.__spliced.targetTarget.name or drv.name}-only-plugins" { } ''
> +          mkdir -p "$out/lib/qt-6"
> +          ln -s "${drv.__spliced.targetTarget or drv}/${self.qtbase.qtPluginPrefix}" "$out/lib/${self.qtbase.qtPluginPrefix}"

No /lib
