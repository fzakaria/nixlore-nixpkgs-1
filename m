From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: use stdenv shared library extension when creating p11-kit symlink
Date: Tue, 04 Feb 2025 07:35:24 +0000
Message-ID: <379263.rc1940640989@nixpkgs.nixlore.dev>
In-Reply-To: <379263.rc1940627529@nixpkgs.nixlore.dev>
References: <379263@nixpkgs.nixlore.dev> <379263.rc1940627529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379263#discussion_r1940640989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -175,7 +175,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = lib.optionalString useP11kit ''
>      # Replace built-in trust with p11-kit connection
> -    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust.so $out/lib/libnssckbi.so
> +    ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libnssckbi.so

I expect so.  `libnssckbi.dylib` is also referenced by various places on the internet.
