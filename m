From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 01:54:41 +0000
Message-ID: <320783.rc1653822763@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653148133@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653148133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653822763
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  inherit (grammarDrv) version;
> +
> +  snakeCaseName = lib.replaceStrings [ "-" ] [ "_" ] name;
> +  drvPrefix = "python-${name}";
> +  langIdentOverrides = {
> +    tree_sitter_org_nvim = "tree_sitter_org";
> +  };
> +  langIdent = langIdentOverrides.${snakeCaseName} or snakeCaseName;

Personally I believe this is cleaner and easier to maintain than a if statement

What if new a tree-sitter grammar gets added with a weird name like `tree_sitter_org_nvim` 😂? We can simply put another "override" in there
