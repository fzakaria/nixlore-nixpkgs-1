From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 10:36:25 +0000
Message-ID: <320783.rc1654568558@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653148133@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653148133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1654568558
X-GitHub-Login: Janik-Haag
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

>  Also, please put a comment stating why you are replacing the name here.

Could you please tell me why you are renaming here?
Looking at the commit, it seems to have been named this name rather deliberately: https://github.com/NixOS/nixpkgs/commit/1705882eb6d2c716e6ce500f32e92b0055d3a5c2

And before introducing hacky workarounds here, we should change the name in general or just leave it as is.

> What if new a tree-sitter grammar gets added with a weird name like tree_sitter_org_nvim 😂? 

Then more packages have to worry about it since it would also result in conflicts in our general tree-sitter infrastructure, so doing this workaround here appears to be a bad idea because it will cause more overhead in the long term.
