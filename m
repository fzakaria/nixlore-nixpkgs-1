From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtbase: fix Darwin build by removing obsolete patches
Date: Mon, 28 Oct 2024 22:37:43 +0000
Message-ID: <351984.rc1819858813@nixpkgs.nixlore.dev>
In-Reply-To: <351984.rc1819833111@nixpkgs.nixlore.dev>
References: <351984@nixpkgs.nixlore.dev> <351984.rc1819833111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351984#discussion_r1819858813
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -146,13 +149,26 @@ stdenv.mkDerivation (finalAttrs: ({
> [...]
> +        mkspecs/features/mac/default_pre.prf \
> +        mkspecs/features/mac/sdk.mk \
> +        mkspecs/features/mac/sdk.prf
> +      do
> +        substituteInPlace "$file" \
> +          --replace-quiet '/usr/bin/xcode-select' '${lib.getBin xcbuild}/bin/xcode-select' \
> +          --replace-quiet '/usr/bin/xcrun' '${lib.getBin xcbuild}/bin/xcrun' \
> +          --replace-quiet '/usr/libexec/PlistBuddy' '${lib.getBin xcbuild}/bin/PlistBuddy'

Sure, why not. (Pushed some miscellaneous other fixes and building again.)
