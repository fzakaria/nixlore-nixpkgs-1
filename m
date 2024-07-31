From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Wed, 31 Jul 2024 07:35:06 +0000
Message-ID: <305538.rc1698042587@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1698042587
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +  withMySQL ? false,
> +  withOpenssl ? true,
> +  withPgSQL ? false,
> +  withSQLite ? true,
> +  withZlib ? true,
> +  wslay,
> +  xapian,
> +  zlib,

This is really hard to make sense of. Instead of using an alphabetical order, consider using the order in which these variables appear later in the derivation, except for the feature flags, which should be placed at the bottom of the list by convention.
