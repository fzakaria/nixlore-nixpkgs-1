From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 04:14:52 +0000
Message-ID: <264965.rc1382503272@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382503226@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382503226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382503272
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -313,7 +313,9 @@ let
>  
>        qmake = callPackage ({ qtbase }: makeSetupHook {
>          name = "qmake-hook";
> -        propagatedBuildInputs = [ qtbase.dev ];
> +        ${if stdenv.buildPlatform == stdenv.hostPlatform
> +          then "propagatedBuildInputs"
> +          else "depsTargetTargetPropagated"} = [ qtbase.dev ];

Remember, `qtbase` is both a build tool (`qmake`) and a library (`libQt5Base`).  The line above deals with the library.
