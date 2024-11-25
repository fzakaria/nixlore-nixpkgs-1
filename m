From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: switch to new sdk pattern on darwin and fixes build
Date: Mon, 25 Nov 2024 07:14:34 +0000
Message-ID: <358792.rc1855954907@nixpkgs.nixlore.dev>
In-Reply-To: <358792.patch.1fb09cba7f56@nixpkgs.nixlore.dev>
References: <358792@nixpkgs.nixlore.dev> <358792.patch.1fb09cba7f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358792#discussion_r1855954907
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
> @@ -60,11 +58,8 @@ stdenv.mkDerivation rec {
> [...]
>    ] ++ lib.optionals enableVTK [
>      vtk
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    ApplicationServices
> -    Cocoa
> -    libiconv
> -  ] ++ lib.optionals enablePython [ swig python ];
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk ]

(Unnecessary, as noted on the `vtk` PR.)
