From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix dovecot for aarch64-darwin
Date: Wed, 29 Nov 2023 01:30:10 +0000
Message-ID: <270754.rc1408607271@nixpkgs.nixlore.dev>
In-Reply-To: <270754.patch.ac7c74553912@nixpkgs.nixlore.dev>
References: <270754@nixpkgs.nixlore.dev> <270754.patch.ac7c74553912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270754#discussion_r1408607271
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

this upstream commit fixes the issue.
https://github.com/dovecot/core/pull/211

https://github.com/dovecot/core/commit/0a6198c690c063f05934b4981793e1ddb7ca24b3
https://github.com/dovecot/core/commit/3294f9074a1c6f2b64f956a21dea3b8b51b33aaf
