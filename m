From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: don't use FreeBSD kernel version, use libc version
Date: Wed, 19 Mar 2025 06:59:48 +0000
Message-ID: <387383.rc2002557626@nixpkgs.nixlore.dev>
In-Reply-To: <387383.rc2000604190@nixpkgs.nixlore.dev>
References: <387383@nixpkgs.nixlore.dev> <387383.rc2000604190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387383#discussion_r2002557626
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -49,8 +49,7 @@ stdenv.mkDerivation rec {
>    separateDebugInfo = stdenv.hostPlatform.isLinux;
>  
>    preConfigure = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> -    substituteInPlace configure --replace '`uname -r`' \
> -        ${toString stdenv.hostPlatform.parsed.kernel.version}.0-
> +    substituteInPlace configure --replace '`uname -r`' ${stdenv.cc.libc.version}-

fixed
