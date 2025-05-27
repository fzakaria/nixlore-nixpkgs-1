From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 27 May 2025 11:34:12 +0000
Message-ID: <409007.rc2108946323@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2108892447@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2108892447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2108946323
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

So, I don't know much about tree-sitter to be honest.  
But see the readme:
https://github.com/derekstride/tree-sitter-sql?tab=readme-ov-file#step-1-download-the-parser-files

Without these files, you can't compile. It seems these files are fairly big so they are distributed directly on the gh-pages of the repo.  
I should be able to target an older commit for it though, but they have their own commit for their "deployment", see: https://github.com/DerekStride/tree-sitter-sql/commits/gh-pages
