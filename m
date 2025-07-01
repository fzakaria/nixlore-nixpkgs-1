From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add section about pg_config
Date: Tue, 01 Jul 2025 14:47:33 +0000
Message-ID: <421516.rc2177810508@nixpkgs.nixlore.dev>
In-Reply-To: <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
References: <421516@nixpkgs.nixlore.dev> <421516.patch.e031c5ff6b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421516#discussion_r2177810508
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -260,6 +260,36 @@ Thus:
> [...]
> +
> +This approach is done for the following reasons:
> +
> +* By using a shell script, cross compilation of extensions is made easier.
> +
> +* The upstream implementation expects `pg_config` to be placed into the same directory
> +  as the `postgres` binary (i.e. `$out/bin`) however the better place in nixpkgs was
> +  `$dev/bin` for a smaller runtime closure and no cyclic references.

I'd not focus on "what did we do before", but "what would be the problem if we did that now".

So in this paragraph: If we were to put pg_config in `$out`, we'd have a huge closure size, period.
