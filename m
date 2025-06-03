From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:20:00 +0000
Message-ID: <406740.rc2125103033@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124365564@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124365564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125103033
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +        let
> +          default = columnDefaults.${columnName};
> +          column = columns.${columnName} or { };
> +        in
> +        lib.optional (columnName != indexColumn) {
> +          name = columnName;
> +          value = lib.genAttrs rowNames (n: column.${n} or default);
> +        }

Harder to read though, and just because of Nix internals?
