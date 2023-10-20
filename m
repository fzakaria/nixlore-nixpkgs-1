From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Fri, 20 Oct 2023 08:32:09 +0000
Message-ID: <262224.rc1366653953@nixpkgs.nixlore.dev>
In-Reply-To: <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev> <262224.patch.47646a34bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#discussion_r1366653953
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace Makefile \
> +      --replace /usr/local/pgsql ${postgresql} \
> +      --replace -L/usr/local/lib "" \
> +      --replace -I/usr/local/include ""
> +    substituteInPlace tsja.c --replace /usr/local/lib/mecab ${mecab}/lib/mecab
> +  '';
> +
> +  buildInputs = [ postgresql mecab ];

```suggestion
  buildInputs = [ mecab postgresql ];
```
