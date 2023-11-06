From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: pin clang version to clang 15
Date: Mon, 06 Nov 2023 00:56:30 +0000
Message-ID: <265562.rc1382691591@nixpkgs.nixlore.dev>
In-Reply-To: <265562.patch.e526bb775603@nixpkgs.nixlore.dev>
References: <265562@nixpkgs.nixlore.dev> <265562.patch.e526bb775603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265562#discussion_r1382691591
X-GitHub-Login: wegank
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

What about [this patch](https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-qt/qtwebengine/files/qtwebengine-5.15.10_p20230623-clang16.patch?id=cabf41c23f991bab20e24a1206431f3c34ab028e)?
