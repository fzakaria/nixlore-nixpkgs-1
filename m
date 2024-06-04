From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-plugins: init at 1.0.2
Date: Tue, 04 Jun 2024 11:16:19 +0000
Message-ID: <317155.rc1625818742@nixpkgs.nixlore.dev>
In-Reply-To: <317155.patch.deb266de67da@nixpkgs.nixlore.dev>
References: <317155@nixpkgs.nixlore.dev> <317155.patch.deb266de67da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155#discussion_r1625818742
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
> @@ -30,20 +25,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-O7s92N54+zIl07eIdK/puoSve/qJ3O01fTh0TP+VdZA=";
>    };
>  
> -  cmakeFlags = [ "-DBUILD_CSOUND_AC=0" ] # fails to find Score.hpp
> -    ++ lib.optional stdenv.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
> +  cmakeFlags = lib.optional stdenv.isDarwin "-DCS_FRAMEWORK_DEST=${placeholder "out"}/lib"
>      # Ignore gettext in CMAKE_PREFIX_PATH on cross to prevent find_program picking up the wrong gettext
>      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin";

Can you use `canExecute` instead?
