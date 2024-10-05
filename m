From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtdeclarative: re-enable qml caching
Date: Sat, 05 Oct 2024 07:57:05 +0000
Message-ID: <339706.rc1788534958@nixpkgs.nixlore.dev>
In-Reply-To: <339706@nixpkgs.nixlore.dev>
References: <339706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339706#discussion_r1788534958
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch b/pkgs/development/libraries/qt-6/patches/qtdeclarative-invalidate-caches-from-mismatched-store-paths.patch
> @@ -0,0 +1,112 @@
> [...]
> +         return false;
> +     }
> +
> ++#if defined(QML_COMPILE_HASH) && defined(QML_COMPILE_HASH_LENGTH) && QML_COMPILE_HASH_LENGTH > 0
> ++    if (nix__isNixApplication() && unitUrl.scheme() == QStringLiteral("qrc")) {
> ++        // If the application is running from the nix store, we can safely save
> ++        // bytecode for its embedded QML files as long as we hash the
> ++        // application path into the version.

Maybe we should explain how this actually helps invalidate the caches.
