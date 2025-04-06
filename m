From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 20:42:46 +0000
Message-ID: <396255.rc2030265434@nixpkgs.nixlore.dev>
In-Reply-To: <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030265434
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    if [ ! -d "mkdocs_simple_blog" ] && [ -d "mkdocs-simple-blog" ]; then
> +      mv mkdocs-simple-blog mkdocs_simple_blog
> +    fi
> +
> +    # Create an __init__.py if it doesn't exist
> +    if [ ! -f "mkdocs_simple_blog/__init__.py" ]; then
> +      touch mkdocs_simple_blog/__init__.py
> +    fi

Avoid doing those conditional patches.
If those patches are needed, apply them unconditionally. It is better to let the derivation break if they happen to stop being relevant in the future.

Also, making a PR upstream (or at least opening an issue) seems like a relevant thing to do.
