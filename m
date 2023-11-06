From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: pin clang version to clang 15
Date: Mon, 06 Nov 2023 01:36:52 +0000
Message-ID: <265562.rc1382706562@nixpkgs.nixlore.dev>
In-Reply-To: <265562.rc1382509540@nixpkgs.nixlore.dev>
References: <265562@nixpkgs.nixlore.dev> <265562.rc1382509540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265562#discussion_r1382706562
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

I should also add that I did try to build it with clang 16. After backporting the patches for HarfBuzz, I found that v8 was failing to compile for the same reasons that nodejs_18 (and older) and v8 were failing to compile. That’s what prompted me to take the same approach as was taken to fix those build failures.

One of my assumptions is the clang developers mean it when they this will become a hard error in the future. Diagnosing and fixing these problems is the most time-consuming part of a default clang update, so if I can avoid having to do it again, I’d like to take that approach.

If it turns out the clang choose to make it a hard error only in C++17 mode and not one in C++14 and earlier, these pins can be revisited as long as compiling in C++14 mode works and does not have ABI implications.
