From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: pin clang version to clang 15
Date: Sun, 05 Nov 2023 05:26:22 +0000
Message-ID: <265562.rc1382509540@nixpkgs.nixlore.dev>
In-Reply-To: <265562.patch.e526bb775603@nixpkgs.nixlore.dev>
References: <265562@nixpkgs.nixlore.dev> <265562.patch.e526bb775603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265562#discussion_r1382509540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -288,6 +289,12 @@ let
>        qtwayland = callPackage ../modules/qtwayland.nix {};
>        qtwebchannel = callPackage ../modules/qtwebchannel.nix {};
>        qtwebengine = callPackage ../modules/qtwebengine.nix {
> +        # The version of Chromium used by Qt WebEngine 5.15.x does not build with clang 16 due to
> +        # -Wenum-constexpr-conversion errors in v8 and incompatible function pointer conversion
> +        # errors in harfbuzz-ng. Pinning the version to clang 15 allows it to build.

Your github comment says

> The HarfBuzz error is fixable, but the v8 one is not.

I assume you mean "is not fixed by disabling warnings".  If so, then it the problem won't get better with future versions of clang, and qtwebengine-5.x is not getting any more updates to its chromium, so I guess we don't have to worry about the pin getting stale.
