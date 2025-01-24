From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 04:53:11 +0000
Message-ID: <365057.rc1928085851@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927903216@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927903216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928085851
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>        "--enable-shared"
>      ]
>      ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
> -    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
> +    ++ lib.optionals (stdenv.hostPlatform.cc == "clang" && !stdenv.hostPlatform.isDarwin) [

This is something with the configure script not working right.
