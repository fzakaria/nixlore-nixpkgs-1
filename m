From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Wed, 06 Nov 2024 06:18:59 +0000
Message-ID: <352419.rc1830444196@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1830444196
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -185,9 +185,28 @@ let
> [...]
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, runCommand, qtbase, qtwayland }: makeSetupHook
>            {
>              name = "wrap-qt6-apps-hook";
> +            propagatedBuildInputs = [ makeBinaryWrapper ];
> +              depsTargetTargetPropagated = [
> +              (runCommand "${qtbase.__spliced.targetTarget.name or qtbase.name}-only-plugins" { } ''

Maybe extract this into a function?
