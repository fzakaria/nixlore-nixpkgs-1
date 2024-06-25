From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 25 Jun 2024 15:51:38 +0000
Message-ID: <320783.rc1653095635@nixpkgs.nixlore.dev>
In-Reply-To: <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.patch.ae60281ac113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653095635
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    tree_sitter_org_nvim = "tree_sitter_org";
> +  };
> +  langIdent = langIdentOverrides.${snakeCaseName} or snakeCaseName;
> +in
> +assert (lib.assertMsg (!(grammarDrv.meta ? license)) ''
> +  As of this writing, ${grammarDrv.pname} surprisingly doesn't have a license.
> +  This trap is set here to guarantee that if it ever does have a license, this package will inherit the license.
> +'');

What, why? This code, will just be licensed under MIT since that's what nixpkgs is licensed under. Yes, the original grammar might have another licenses, but that really doesn't matter here, and nix allows you to keep track of your (license) dependency-graph. For example, Neovim is licensed under Apache License 2.0 while Tree-Sitter, one of its build inputs is licensed under MIT, but this doesn't mean that Neovim inherits the license. Please remove this nonsensical assert statement.

```suggestion
```
