From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.4.10 -> 1.5.2
Date: Fri, 20 Jun 2025 00:25:07 +0000
Message-ID: <408741.rc2157816766@nixpkgs.nixlore.dev>
In-Reply-To: <408741.patch.d118ad08c369@nixpkgs.nixlore.dev>
References: <408741@nixpkgs.nixlore.dev> <408741.patch.d118ad08c369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408741#discussion_r2157816766
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
> @@ -27,16 +27,15 @@ stdenv.mkDerivation rec {
> [...]
> -    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
> -  ];
> -
>    dontWrapQtApps = true;
>  
> +  # Fix CMakeLists.txt to use new find_package syntax
> +  preConfigure = ''
> +    sed -i 's|find_qt(|find_package(Qt6 |' CMakeLists.txt

please use substituteInPlace
