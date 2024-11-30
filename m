From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Sat, 30 Nov 2024 09:16:35 +0000
Message-ID: <359755.rc1864176008@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#discussion_r1864176008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -143,6 +152,9 @@ qtModule {
>        --replace "AppleClang" "Clang"
>      substituteInPlace cmake/Functions.cmake \
>        --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
> +    # Disable metal shader compilation, Xcode only

Nitpick. Can we make this substitution and the `AppleClang` one running on all platforms? Than we won't break macos if the package is updated.
