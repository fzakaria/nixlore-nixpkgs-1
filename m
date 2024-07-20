From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Sat, 20 Jul 2024 21:58:56 +0000
Message-ID: <303758.rc1685542159@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1685542159
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    postgresql
> +    gpgme
> +  ];
> +
> +  strictDeps = true;
> +
> +  prePatch = ''
> +    substituteInPlace src/sql_pg.c --replace-warn "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>";

```suggestion
    substituteInPlace src/sql_pg.c \
      --replace-warn "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>"
```
```      
    substituteInPlace src/sql_pg.c \
      --replace-warn "#include <postgresql/libpq-fe.h>" \
                              "#include <${postgresql}/include/libpq-fe.h>"
```
Breaking line because it's a long line. And it also splits the file from the what is being replaced.
Alternatively, because it is long, you could break further, if you wish. (Such that is aligned.)
