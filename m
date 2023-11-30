From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix dovecot for aarch64-darwin
Date: Thu, 30 Nov 2023 09:27:56 +0000
Message-ID: <270754.rc1410392081@nixpkgs.nixlore.dev>
In-Reply-To: <270754.rc1408607271@nixpkgs.nixlore.dev>
References: <270754@nixpkgs.nixlore.dev> <270754.rc1408607271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270754#discussion_r1410392081
X-GitHub-Login: kfiz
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

Thx for looking. Looks like future major release will be released from  `main`: https://dovecot.org/pipermail/dovecot-news/2022-February/000472.html
So this could mean the commits you mentioned might not land until 2.4. So it might make sense to include the patch for the time being.
