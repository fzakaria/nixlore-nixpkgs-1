From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 11:40:58 +0000
Message-ID: <406740.rc2137663199@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124370688@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124370688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2137663199
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/columnar.nix b/pkgs/development/cuda-modules/_cuda/db/columnar.nix
> @@ -0,0 +1,91 @@
> [...]
> +          value = lib.genAttrs rowNames (n: column.${n} or default);
> +        }
> +      ) colNames
> +    );
> +
> +  symmDiff = left: right: {
> +    onlyLeft = lib.filterAttrs (name: _: !(lib.hasAttr name right)) left;
> +    onlyRight = lib.filterAttrs (name: _: !(lib.hasAttr name left)) right;

`removeAttrs` must be performing a list scan rather than a hash table lookup?
