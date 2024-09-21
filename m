From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteo-qt: init at 3.4
Date: Sat, 21 Sep 2024 13:48:09 +0000
Message-ID: <343502.rc1769564794@nixpkgs.nixlore.dev>
In-Reply-To: <343502.patch.377462189133@nixpkgs.nixlore.dev>
References: <343502@nixpkgs.nixlore.dev> <343502.patch.377462189133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343502#discussion_r1769564794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      qt5.qttools
> +      qt5.wrapQtAppsHook
> +    ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    lxml
> +    pyqt5
> +  ];

```suggestion
  nativeBuildInputs = [
      qt5.qttools
      qt5.wrapQtAppsHook
    ];

  build-system = with python3Packages; [ sip ];

  dependencies = with python3Packages; [
    lxml
    pyqt5
  ];
```
