From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: fix darwin
Date: Thu, 25 Apr 2024 00:45:35 +0000
Message-ID: <306370.rc1578672072@nixpkgs.nixlore.dev>
In-Reply-To: <306370.rc1576989234@nixpkgs.nixlore.dev>
References: <306370@nixpkgs.nixlore.dev> <306370.rc1576989234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306370#discussion_r1578672072
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -60,7 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DLauncher_BUILD_PLATFORM=nixpkgs"
>    ] ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
>    ++ lib.optionals (lib.versionOlder qtbase.version "6") [ "-DLauncher_QT_VERSION_MAJOR=5" ]
> -  ++ lib.optionals stdenv.isDarwin [ "-DINSTALL_BUNDLE=nodeps" "-DMACOSX_SPARKLE_UPDATE_FEED_URL=''" ];
> +  ++ lib.optionals stdenv.isDarwin [
> +    "-DINSTALL_BUNDLE=nodeps"
> +    "-DMACOSX_SPARKLE_UPDATE_FEED_URL=''"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/Applications/"

but is PRISMLAUNCHER_JAVA_PATHS set? this is what allows the launcher to detect the java paths we include <https://github.com/NixOS/nixpkgs/blob/117f86f9fa6d01d1041ed9186ecbdcad9e42d57f/pkgs/games/prismlauncher/wrapper.nix#L119>

edit: it should be as `wrapQtAppsHook` does account for this
https://github.com/NixOS/nixpkgs/blob/921527b8658e1e319d40d6adf4f473343a738f64/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L77
