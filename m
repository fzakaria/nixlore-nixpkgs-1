From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: fixate the Linux version
Date: Wed, 23 Apr 2025 13:30:32 +0000
Message-ID: <401073.rc2056065303@nixpkgs.nixlore.dev>
In-Reply-To: <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
References: <401073@nixpkgs.nixlore.dev> <401073.patch.fb14fab9778f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401073#discussion_r2056065303
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
> @@ -263,6 +263,8 @@ stdenv.mkDerivation rec {
>        "-DQT_FEATURE_system_sqlite=ON"
>        "-DQT_FEATURE_openssl_linked=ON"
>        "-DQT_FEATURE_vulkan=ON"
> +      # https://bugreports.qt.io/browse/QTBUG-136060

Can you maybe add a small comment here that explains why we're doing this, just so people don't have to go read the bug tracker? Just one line like "don't leak OS version into the final output"
