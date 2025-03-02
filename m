From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 06:27:26 +0000
Message-ID: <386257.rc1976551532@nixpkgs.nixlore.dev>
In-Reply-To: <386257.patch.cdd88fefd4cc@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev> <386257.patch.cdd88fefd4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#discussion_r1976551532
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -113,17 +128,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildInputs =
>      [
>        zlib
>        libxcrypt
>        sqlite
>      ]
> +    ++ lib.optionals (cryptsetupSupport == true) [ cryptsetup ]

Could use `lib.optional`
