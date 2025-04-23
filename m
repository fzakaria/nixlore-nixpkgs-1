From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fixate the Linux version
Date: Wed, 23 Apr 2025 09:32:58 +0000
Message-ID: <401073.rc2055655564@nixpkgs.nixlore.dev>
In-Reply-To: <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
References: <401073@nixpkgs.nixlore.dev> <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401073#discussion_r2055655564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
> @@ -278,7 +279,9 @@ stdenv.mkDerivation rec {
>      ]
>      ++ lib.optional (
>        qttranslations != null && !isCrossBuild
> -    ) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
> +    ) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations"
> +    # https://bugreports.qt.io/browse/QTBUG-136060
> +    ++ lib.optional stdenv.hostPlatform.isLinux "-DCMAKE_SYSTEM_VERSION=${linuxKernel.kernels.linux_default.version}";

Can we just set this to "nixpkgs" or something? Arbitrary kernel version is pretty silly. Also, does it have to be Linux specific?
