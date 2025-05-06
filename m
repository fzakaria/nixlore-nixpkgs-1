From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 18:36:48 +0000
Message-ID: <401584.rc2076049630@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076036190@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076036190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076049630
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux) [
> +      kdePackages.qtwayland
> +    ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    kdePackages.qtkeychain
> +    kdePackages.qtwebengine

```

  buildInputs = [
    kdePackages.extra-cmake-modules
    kdePackages.qtbase
    kdePackages.qtdeclarative
    kdePackages.qttools
    kdePackages.qtkeychain
    libre-graph-api-cpp-qt-client
    kdsingleapplication
  ];

  nativeBuildInputs = [
    cmake
    kdePackages.wrapQtAppsHook
  ];
```

Is what you should have.
