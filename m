From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Thu, 14 Nov 2024 13:05:11 +0000
Message-ID: <345941.rc1842189269@nixpkgs.nixlore.dev>
In-Reply-To: <345941.rc1841881481@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.rc1841881481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1842189269
X-GitHub-Login: wolfgangwalther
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

I was just thinking out loud here a bit. We have #61580 and are evaluating the possibility to add a `libpq` package. This is just one more data-point in supporting this.

I'm fine with the changes as they are right now here and will take a note for myself to eventually get to the libpq package - and then change this code here to use it, too.
