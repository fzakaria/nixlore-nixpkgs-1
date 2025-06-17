From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:57:25 +0000
Message-ID: <388463.rc2151854304@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151854304
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -0,0 +1,220 @@
> [...]
> +  libmysqlclient,
> +  withPgSQL ? false,
> +  libpq,
> +  withSQLite ? true,
> +  sqlite,
> +  withLua ? false,
> +  lua5_3,
> +  ...

We shouldn't need a `...` in package args, doing this prevents `callPackage` from throwing "unexpected arg passed to XYZ" when users implement a bad override.

This comes from you explicitly passing in `args` above, if that really is needed then the alternative would be to use `intersectAttrs`, but it could get messy... What you have now is fine if it's really needed.
