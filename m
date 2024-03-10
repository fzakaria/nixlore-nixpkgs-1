From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: 4.5.0 -> 4.6.1
Date: Sun, 10 Mar 2024 23:31:00 +0000
Message-ID: <294807.rc1519010761@nixpkgs.nixlore.dev>
In-Reply-To: <294807.patch.06663e9c2bff@nixpkgs.nixlore.dev>
References: <294807@nixpkgs.nixlore.dev> <294807.patch.06663e9c2bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294807#discussion_r1519010761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cola/default.nix b/pkgs/applications/version-management/git-cola/default.nix
> @@ -1,21 +1,31 @@
> [...]
> +    hash = "sha256-qAvoBVZt2IwrWFNzGWpCZqj8gbjysGlB/VXaa1CMH4o=";
>    };
>  
>    buildInputs = lib.optionals stdenv.isLinux [ qt5.qtwayland ];
>    propagatedBuildInputs = with python3Packages; [ git pyqt5 qtpy send2trash ];
> -  nativeBuildInputs = with python3Packages; [ setuptools-scm gettext qt5.wrapQtAppsHook ];
> +  nativeBuildInputs = with python3Packages; [ setuptools-scm gettext qt5.wrapQtAppsHook polib ];
>    nativeCheckInputs = with python3Packages; [ git pytestCheckHook ];

This would be a lot easier to parse for humans, if we followed the new style used in python packages where between each inputs there is a new line and we write one package per line.
