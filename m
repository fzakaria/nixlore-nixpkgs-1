From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.2_3: 2.3.16 -> 2.3.17
Date: Sun, 19 Nov 2023 22:27:56 +0000
Message-ID: <265924.rc1398507332@nixpkgs.nixlore.dev>
In-Reply-To: <265924.rc1384773622@nixpkgs.nixlore.dev>
References: <265924@nixpkgs.nixlore.dev> <265924.rc1384773622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265924#discussion_r1398507332
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -133,12 +131,12 @@ self = stdenv.mkDerivation {
> [...]
>  
> -  NIX_LDFLAGS = lib.optionals (!atLeast24) [
> -    # https://github.com/NixOS/nix/commit/3e85c57a6cbf46d5f0fe8a89b368a43abd26daba
> -    (lib.optionalString enableStatic "-lssl -lbrotlicommon -lssh2 -lz -lnghttp2 -lcrypto")
> -    # https://github.com/NixOS/nix/commits/74b4737d8f0e1922ef5314a158271acf81cd79f8
> -    (lib.optionalString (stdenv.hostPlatform.system == "armv5tel-linux" || stdenv.hostPlatform.system == "armv6l-linux") "-latomic")
> -  ];
> +#  NIX_LDFLAGS = lib.optionals (!atLeast24) [

dropped. I checked pkgsStatic does still build, don't have an armv7 machine to test the build there.
