From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Tue, 14 Nov 2023 21:36:30 +0000
Message-ID: <267311.rc1393327280@nixpkgs.nixlore.dev>
In-Reply-To: <267311.patch.e5549185d139@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev> <267311.patch.e5549185d139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#discussion_r1393327280
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -1,9 +1,20 @@
> [...]
> +let
> +  isCrossBuild = stdenv.buildPlatform != stdenv.hostPlatform;
> +in
>  
>  qtModule {
>    pname = "qttools";
> -  propagatedBuildInputs = [ qtbase qtdeclarative ];
> -  outputs = [ "out" "dev" "bin" ];

Maybe I shouldn't change the order here?
