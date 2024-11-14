From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Thu, 14 Nov 2024 12:56:54 +0000
Message-ID: <345941.rc1842178014@nixpkgs.nixlore.dev>
In-Reply-To: <345941.rc1841881481@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.rc1841881481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1842178014
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,28 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    postgresql.dev
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    postgresql.lib
> +  ];

I did not want to include the postgres server in the final package of libpqxx.
There isn't a [libpq](https://www.postgresql.org/docs/current/libpq.html)([src](https://git.postgresql.org/gitweb/?p=postgresql.git;a=tree;f=src/interfaces/libpq;h=91fb9f08b51f8b585ac248baa3931352bce2fbe9;hb=HEAD)) at nixpkgs.
I agree as things are now it is not optimized but is less worse than what it was before?
