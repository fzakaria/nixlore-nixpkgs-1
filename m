From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 15:48:22 +0000
Message-ID: <264965.rc1382599497@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1382503226@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1382503226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382599497
X-GitHub-Login: Artturin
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

Are you sure it deals with only the library? https://github.com/nixos/nixpkgs/blob/753bf0e2933c4d66c0eb8481b60157419bae3629/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh#L37
