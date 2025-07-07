From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: build binaries also when linking statically
Date: Mon, 07 Jul 2025 08:25:09 +0000
Message-ID: <422888.rc2189345352@nixpkgs.nixlore.dev>
In-Reply-To: <422888.patch.933f52d9eac0@nixpkgs.nixlore.dev>
References: <422888@nixpkgs.nixlore.dev> <422888.patch.933f52d9eac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422888#discussion_r2189345352
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -161,28 +154,23 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals (!enableCmdlib) [
>        "bin"
>        "lib"
>      ];
>  
>    postInstall = lib.optionalString (enableCmdlib != true) ''
> -    moveToOutput lib/libdevmapper.so $lib
> +    moveToOutput lib/libdevmapper${stdenv.hostPlatform.extensions.library} $lib

nice
