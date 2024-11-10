From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-1_2_x: 1.2.11 -> 1.2.19
Date: Sun, 10 Nov 2024 12:31:39 +0000
Message-ID: <351401.rc1835683370@nixpkgs.nixlore.dev>
In-Reply-To: <351401.rc1835458618@nixpkgs.nixlore.dev>
References: <351401@nixpkgs.nixlore.dev> <351401.rc1835458618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351401#discussion_r1835683370
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
> @@ -17,17 +30,21 @@ in stdenv.mkDerivation {
> [...]
>  
> -  buildInputs = [ boostPython openssl zlib python311 libiconv ncurses ]
> +  buildInputs = [ boostPython opensslStatic zlib python311 libiconv ncurses ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
>  
> -  preConfigure = "./autotool.sh";
> +  preConfigure = ''
> +    ./autotool.sh

I've amended the build to use `autoreconfHook`.
