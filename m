From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Fri, 06 Dec 2024 23:19:05 +0000
Message-ID: <320783.rc1874113477@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874113477
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +let
> +  inherit (grammarDrv) version;
> +
> +  snakeCaseName = lib.replaceStrings [ "-" ] [ "_" ] name;
> +  drvPrefix = "python-${name}";
> +  # If the name of the grammar attribute differs from the grammar's symbol name,
> +  # it could cause a symbol mismatch at load time. This override ensures the binding can
> +  # find the correct symbol

```suggestion
  # it could cause a symbol mismatch at load time. This manually curated collection of overrides
  # ensures the binding can find the correct symbol
```

I was confused about this singleton attrset, but after reading the code multiple times understood that it's supposed to be a collection which may grow.
