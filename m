From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:18:57 +0000
Message-ID: <406740.rc2125101812@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124354963@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124354963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125101812
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +      // {
> +        type = attrsOf rowType;
> +      }
> +    );
> +
> +  # ∷ ColumnName ⇒ (AttrsOf Any) ⇒ (AttrsOf Column) ⇒ (AttrsOf Column)
> +  defaults =
> +    indexColumn: columnDefaults: columns:

I see. I'll try to come up with a way to remove or document this.

The idea was: "index" is a "column", and we only have predefined "columns" so `ColumnName` is a type (`types.enum`), and `indexName` must be one of its values... yeah I should ditch this
