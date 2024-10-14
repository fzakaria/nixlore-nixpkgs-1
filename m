From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove qt5.mkDerivation usage (trivial cases)
Date: Mon, 14 Oct 2024 20:19:22 +0000
Message-ID: <348577.rc1800026109@nixpkgs.nixlore.dev>
In-Reply-To: <348577.rc1799963843@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev> <348577.rc1799963843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577#discussion_r1800026109
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
> @@ -14,7 +14,7 @@ libsForQt5.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake extra-cmake-modules ];
>  
> -  buildInputs = [ libsForQt5.libkexiv2 libsForQt5.marble ];
> +  buildInputs = [ libsForQt5.wrapQtAppsHook libsForQt5.libkexiv2 libsForQt5.marble ];

Oops, good catch. Fixed.
