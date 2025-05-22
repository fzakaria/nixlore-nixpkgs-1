From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 22 May 2025 00:52:57 +0000
Message-ID: <406740.rc2101420367@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101082897@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101082897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101420367
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/columnar.nix b/pkgs/development/cuda-modules/db/columnar.nix
> @@ -0,0 +1,50 @@
> [...]
> +          column = columns.${columnName} or { };
> +        in
> +        lib.optional (columnName != indexColumn) {
> +          name = columnName;
> +          value = lib.genAttrs rowNames (n: column.${n} or default);
> +        }
> +      ) colNames
> +    );

> By filtering earlier, you can use lib.genAttrs instead of the combination of listToAttrs and concatMap.

I was hoping to stick to `concatMap` because this is called multiple times, but perhaps it's best to postpone all optimizations until the very last moment?..
