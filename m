From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: fix darwin
Date: Wed, 24 Apr 2024 01:33:13 +0000
Message-ID: <306370.rc1577096470@nixpkgs.nixlore.dev>
In-Reply-To: <306370.rc1576989234@nixpkgs.nixlore.dev>
References: <306370@nixpkgs.nixlore.dev> <306370.rc1576989234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306370#discussion_r1577096470
X-GitHub-Login: magistau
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

Well, the wrapped derivation builds and runs fine on my aarch64-darwin
