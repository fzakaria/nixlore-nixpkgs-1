From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: pin clang version to clang 15
Date: Mon, 06 Nov 2023 00:16:16 +0000
Message-ID: <265562.rc1382681138@nixpkgs.nixlore.dev>
In-Reply-To: <265562.rc1382509540@nixpkgs.nixlore.dev>
References: <265562@nixpkgs.nixlore.dev> <265562.rc1382509540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265562#discussion_r1382681138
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

I'm having trouble following this conversation because you're using the term "fixing" for both "disable warnings" and "heavily patch upstream's code".

Let's try to separate these.

If you can get this to build on clang 16 by disabling warnings, you should absolutely do that instead of pinning clang.  If you can't, you should indicate in your comment that merely disabling warnings isn't enough.
