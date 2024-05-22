From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: init
Date: Wed, 22 May 2024 18:19:17 +0000
Message-ID: <313745.rc1610449438@nixpkgs.nixlore.dev>
In-Reply-To: <313745.patch.4298ef36ddf2@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev> <313745.patch.4298ef36ddf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745#discussion_r1610449438
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcups3/package.nix b/pkgs/by-name/li/libcups3/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ++ lib.optional (libressl != null) libressl
> +    ++ lib.optional (libressl == null && openssl != null) openssl
> +    ++ lib.optional (libressl == null && openssl == null && gnutls != null) gnutls
> +    ++ lib.optionals stdenv.isLinux [ avahi dbus poppler_utils ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin; [
> +      configd apple_sdk.frameworks.ApplicationServices
> +    ]);
> +

set strictDeps as true.
