From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Mon, 23 Dec 2024 17:24:54 +0000
Message-ID: <366922.rc1895975033@nixpkgs.nixlore.dev>
In-Reply-To: <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev> <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#discussion_r1895975033
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Non-typical naming confuses libtool which then refuses to use zlib's DLL
>      # in some cases, e.g. when compiling libpng.
>      + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
> -      ln -s zlib1.dll $out/bin/libz.dll
> +      ln -s $out/lib/libz.dll $out/lib/zlib1.dll

Do we really want to lose the link in `$out/bin`? That matches the default search path for Windows shared libs.
