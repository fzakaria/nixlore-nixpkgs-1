From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:06:18 +0000
Message-ID: <365057.rc1927903216@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927903216
X-GitHub-Login: emilazy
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

Is this really about Clang? If it is, then why doesn’t it break on Darwin too, which after all uses the same version of Clang as Linux? What errors occur if this is removed?
