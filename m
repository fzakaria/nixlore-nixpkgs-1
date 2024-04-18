From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6.wrapQtAppsHook: add qtbase and qtwayland to propagatedBuildInputs
Date: Thu, 18 Apr 2024 23:41:03 +0000
Message-ID: <269674.rc1571515610@nixpkgs.nixlore.dev>
In-Reply-To: <269674.patch.039e7dd60ddd@nixpkgs.nixlore.dev>
References: <269674@nixpkgs.nixlore.dev> <269674.patch.039e7dd60ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269674#discussion_r1571515610
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -182,9 +182,18 @@ let
> [...]
>  
>        wrapQtAppsHook = callPackage
> -        ({ makeBinaryWrapper }: makeSetupHook
> +        ({ makeBinaryWrapper, qtbase, qtwayland }: makeSetupHook
>            {
>              name = "wrap-qt6-apps-hook";
> +            propagatedBuildInputs = [ qtbase.dev makeBinaryWrapper ]
> +              ++ lib.optional (lib.meta.availableOn stdenv.targetPlatform qtwayland) qtwayland.dev;

```suggestion
              ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform qtwayland) qtwayland.dev;
```
