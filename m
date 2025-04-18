From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 15:24:19 +0000
Message-ID: <399040.rc2050768780@nixpkgs.nixlore.dev>
In-Reply-To: <399040.patch.7ad1b2838bd3@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev> <399040.patch.7ad1b2838bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#discussion_r2050768780
X-GitHub-Login: emilazy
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

Uh, do we really want to be using `pcsclite` headers when using Apple’s PCSC rather than `pcsclite`? I find this highly dubious; does it fail without?
