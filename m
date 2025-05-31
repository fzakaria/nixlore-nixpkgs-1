From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sat, 31 May 2025 15:33:49 +0000
Message-ID: <409007.rc2117965189@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2108892447@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2108892447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2117965189
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchurl,
> +  setuptools,
> +  tree-sitter,
> +  cython,
> +}:
> +let
> +  parsers = fetchurl {
> +    url = "https://github.com/derekstride/tree-sitter-sql/archive/gh-pages.tar.gz";

I did see this one, but I have no idea how to use it here. As you can see there are many json files in the grammars folder, but at the same time there are many python modules for each tree-sitter that seem to be done manually in `pkgs/development/python-modules/tree-sitter-*`.  
I do see this one though: https://github.com/NixOS/nixpkgs/blob/46990a57903249ec1c3d63f096484c4489fbdd15/pkgs/development/tools/parsing/tree-sitter/update.nix#L193  
I suppose that's what is supposed to generate the grammars/tree-sitter-sql.json?  
I tried to check `tree-sitter.grammars`, which seems to give all grammars, and there is a tree-sitter-sql in it, but no parser.c that is required for the compilation here. 

Is there any doc somewhere on how to use these generated tree-sitter grammars? I feel like I'm completely missing something.
