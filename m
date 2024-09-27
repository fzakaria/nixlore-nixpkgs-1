From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Fri, 27 Sep 2024 18:47:05 +0000
Message-ID: <303758.rc1779019194@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1779019194
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    repo = "gvmd";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Bxq6o98viMMwt2eoiZgPDTYqD/z6jRWYLgH/ZJvkpV4=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace src/sql_pg.c \
> +      --replace-fail "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>"

```suggestion
    substituteInPlace src/sql_pg.c \
      --replace-fail "#include <postgresql/libpq-fe.h>" "#include <libpq-fe.h>"
```
This fixes it for me already. But this should really be raised upstream, I think.
