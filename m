From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 30 Oct 2024 18:33:41 +0000
Message-ID: <352419.rc1823191510@nixpkgs.nixlore.dev>
In-Reply-To: <352419.rc1823071494@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.rc1823071494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823191510
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -167,10 +167,19 @@ let
> [...]
>  
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, qtwayland }: makeSetupHook
>            {
>              name = "wrap-qt6-apps-hook";
>              propagatedBuildInputs = [ makeBinaryWrapper ];
> +            depsTargetTargetPropagated = lib.optionals (lib.meta.availableOn stdenv.targetPlatform qtwayland) [ qtwayland.dev ];

Propagated build inputs only propagate one level, right? I can conceive of some package that encapsulates its use of Qt so that the actual application doesn’t have an explicit `qtbase` dependency and would thus break.
