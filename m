From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: pin clang version to clang 15
Date: Mon, 06 Nov 2023 00:53:23 +0000
Message-ID: <265562.rc1382690692@nixpkgs.nixlore.dev>
In-Reply-To: <265562.rc1382509540@nixpkgs.nixlore.dev>
References: <265562@nixpkgs.nixlore.dev> <265562.rc1382509540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265562#discussion_r1382690692
X-GitHub-Login: reckenrode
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

I’ll clarify the comment, but clang will remain pinned at clang 15 (matching top-level v8 and nodejs_18).

The clang developers have indicated that `-Wenum-constexpr-conversion` will be turned into a hard error in the future. It’s not certain yet whether that will happen for clang 18, but it is certain that Darwin will be updating to clang 18 for 24.11. Pinning clang now avoids having to deal with the breakage in the future.
