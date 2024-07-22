From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Mon, 22 Jul 2024 22:04:35 +0000
Message-ID: <303758.rc1687187525@nixpkgs.nixlore.dev>
In-Reply-To: <303758.rc1687179817@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.rc1687179817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1687187525
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    hash = "sha256-Bxq6o98viMMwt2eoiZgPDTYqD/z6jRWYLgH/ZJvkpV4=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace src/sql_pg.c \
> +       --replace-fail "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>"
> +    substituteInPlace doc/CMakeLists.txt \
> +                        --replace-fail "share/doc/gvm/html/" "\''${GMP_DIR}/doc/gvm/html/" \

yes it is correct,
