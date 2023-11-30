From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix dovecot for aarch64-darwin
Date: Thu, 30 Nov 2023 01:40:04 +0000
Message-ID: <270754.rc1410057595@nixpkgs.nixlore.dev>
In-Reply-To: <270754.rc1408607271@nixpkgs.nixlore.dev>
References: <270754@nixpkgs.nixlore.dev> <270754.rc1408607271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270754#discussion_r1410057595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -66,6 +66,9 @@ stdenv.mkDerivation rec {
>        url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
>        hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
>      })
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # fix timespec calls
> +    ./timespec.patch

oh -- i don't know. my guess is maybe not. those changes are in main and it looks to me that the 2.3 releases are getting branched off the release-2.3 branch and not main -- from a casual sample of commits from https://github.com/dovecot/core/commits/2.3.21 and https://github.com/dovecot/core/commits/release-2.3

i don't have experience with dovecot, fwiw.
