From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 03:05:47 +0000
Message-ID: <264965.rc1382497528@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.dc61c9062709@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.dc61c9062709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1382497528
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -90,11 +137,13 @@ buildPythonPackage rec {
> [...]
>      ++ lib.optional withSerialPort qtserialport
>      ++ lib.optional withTools qttools
> -  ;
> +  );
>  
>    buildInputs = with libsForQt5; [
>      dbus
> +  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [

please clean up the conditionals on staging
