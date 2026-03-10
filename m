From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 10 Mar 2026 00:08:12 +0000
Message-ID: <406748.rc2908584325@nixpkgs.nixlore.dev>
In-Reply-To: <406748.rc2908218130@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.rc2908218130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2908584325
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-YYdwZ0Hypd2fihpsQ6gPht6vHqcpeYP41TahC9jgxzQ=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ jinja2 ];
> +
> +  # Tests require a git repo

That's correct...if this package is installed in a place that's _not_ an existing git repository, then 2 of my tests would fail

- https://github.com/gordon-code/jinja2-git-dir/blob/main/tests/test_jinja2_git_dir.py#L18
- https://github.com/gordon-code/jinja2-git-dir/blob/main/tests/test_jinja2_git_dir.py#L160
