From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 16:24:14 +0000
Message-ID: <406740.rc2124370688@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124370688
X-GitHub-Login: ConnorBaker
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

```suggestion
    onlyLeft = lib.removeAttrs left (lib.attrNames right);
    onlyRight = lib.removeAttrs right (lib.attrNames left);
```
