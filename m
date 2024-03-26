From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Mar 2024 14:34:20 +0000
Message-ID: <276937.rc1539377906@nixpkgs.nixlore.dev>
In-Reply-To: <276937.rc1539218692@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.rc1539218692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1539377906
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook qt5.wrapQtAppsHook ];
> +
> +  qtWrapperArgs = [
> +    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins/platforms"
> +  ];

I'd guess it had more to do with using `nativeBuildInputs` as the necessary hooks wouldn't be run otherwise.
