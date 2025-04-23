From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Wed, 23 Apr 2025 22:29:57 +0000
Message-ID: <396753.rc2056949194@nixpkgs.nixlore.dev>
In-Reply-To: <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2056949194
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # Updated postPatch to handle the actual directory structure
> +  postPatch = ''
> +    # Create the proper Python package structure
> +    mkdir -p mkdocs_simple_blog
> +    cp -r template mkdocs_simple_blog/
> +    cp -r *.py mkdocs_simple_blog/
> +    touch mkdocs_simple_blog/__init__.py
> +  '';

The package builds without this, and the directory structure in ` result/lib/python3.12/site-packages/mkdocs_simple_blog/` seems OK.
What did you include this for?
