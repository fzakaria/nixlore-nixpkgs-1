From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Sat, 25 Nov 2023 00:40:16 +0000
Message-ID: <264964.rc1404694774@nixpkgs.nixlore.dev>
In-Reply-To: <264964.patch.b0e9e6397692@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.patch.b0e9e6397692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1404694774
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -353,7 +351,8 @@ let
>  
>        wrapQtAppsHook = callPackage ({ makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook {
>          name = "wrap-qt5-apps-hook";
> -        propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]
> +        propagatedBuildInputs = [ makeBinaryWrapper ];
> +        depsTargetTargetPropagated = [ qtbase.dev ]

what about the build tools?
