From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 13:50:12 +0000
Message-ID: <365057.rc1923764830@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923764830
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>        "--enable-shared"
>      ]
>      ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
> -    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
> +    ++ lib.optionals (stdenv.cc.isClang && !stdenv.hostPlatform.isDarwin) [

Should this be checking `hostPlatform.cc == "clang"` instead of `stdenv.cc.isClang`?
