From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 03:25:44 +0000
Message-ID: <264965.rc1381127419@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.c8c7a452bb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381127419
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -21,20 +22,21 @@ in buildPythonPackage rec {
> [...]
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [
>      pkg-config
>      qmake
> -    sip
> +    buildPackages.python3Packages.sip

Let's see what the consequences of passing spliced as self in makeScopeWithSplicing are https://github.com/NixOS/nixpkgs/pull/265136
