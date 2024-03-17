From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 13:11:21 +0000
Message-ID: <295557.rc1527504617@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527488551@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527488551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527504617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,243 @@ let cross = if crossSystem != null
> [...]
> +
> +      gnutar_ = (gnutar.override { libintl = null; }).overrideAttrs (old: {
> +        configureFlags = [
> +          "--disable-nls"
> +        ] ++ old.configureFlags or [];
> +      });
> +
> +      xz_ = xz.override { enableStatic = true; };

gnutar and xz were already part of the bootstrap tools so i just used them. most of the space the from the bootstrap tools is due to clang and the all the include files, iirc. libarchive still links to decompression libraries so there isn't any space savings.

both gnutar and xz are used by bootstrap stages where libarchive is not, so i don't see the need to add an additional dependency or what benefit it provides over what is implemented.
