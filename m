From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berry: fix darwin build
Date: Tue, 05 Nov 2024 19:50:06 +0000
Message-ID: <353759.rc1829920691@nixpkgs.nixlore.dev>
In-Reply-To: <353759.rc1829917197@nixpkgs.nixlore.dev>
References: <353759@nixpkgs.nixlore.dev> <353759.rc1829917197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353759#discussion_r1829920691
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
> @@ -51,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs configure
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
> +

Looks like that works, too. Thanks for linking to the source to see those declarations!
