From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Thu, 14 Nov 2024 09:48:29 +0000
Message-ID: <345941.rc1841887448@nixpkgs.nixlore.dev>
In-Reply-To: <345941.rc1841881481@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.rc1841881481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1841887448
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

Ah.. you probably want `postgresql.lib` only. But then splicing doesn't work anymore and that's why you add `postgresql.dev`?

Hm. I think what you would really like to have is a separate `libpq` package, correct?
