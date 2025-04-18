From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 22:39:59 +0000
Message-ID: <399040.rc2051208429@nixpkgs.nixlore.dev>
In-Reply-To: <399040.rc2050768780@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.rc2050768780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2051208429
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
> @@ -35,43 +34,36 @@ stdenv.mkDerivation rec {
> [...]
> +    ]
> +    ++ lib.optional (!withApplePCSC)
> +      "--with-pcsc-provider=${lib.getLib pcsclite}/lib/libpcsclite${stdenv.hostPlatform.extensions.sharedLibrary}";
>  
>    PCSC_CFLAGS = lib.concatStringsSep " " (
>      lib.optionals withApplePCSC [
> -      "-I${darwin.apple_sdk.frameworks.PCSC}/Library/Frameworks/PCSC.framework/Headers"
>        "-I${lib.getDev pcsclite}/include/PCSC"

You are right.
