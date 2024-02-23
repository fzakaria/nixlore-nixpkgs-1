From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support gnutls
Date: Fri, 23 Feb 2024 17:06:54 +0000
Message-ID: <290003.rc1500950202@nixpkgs.nixlore.dev>
In-Reply-To: <290003.rc1495923489@nixpkgs.nixlore.dev>
References: <290003@nixpkgs.nixlore.dev> <290003.rc1495923489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290003#discussion_r1500950202
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -98,6 +100,9 @@ stdenv.mkDerivation rec {
>        "--with-unbound-root-key-file=${dns-root-data}/root.key"
>        (lib.withFeature withP11-kit "p11-kit")
>        (lib.enableFeature cxxBindings "cxx")
> +    ] ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
> +      "--disable-non-suiteb-curves"

You were right. This was not needed. Removed.
