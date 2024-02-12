From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.linear-garage-door: init at 0.2.9
Date: Mon, 12 Feb 2024 20:24:56 +0000
Message-ID: <288329.rc1486733152@nixpkgs.nixlore.dev>
In-Reply-To: <288329.patch.734caabaf0cd@nixpkgs.nixlore.dev>
References: <288329@nixpkgs.nixlore.dev> <288329.patch.734caabaf0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288329#discussion_r1486733152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linear-garage-door/default.nix b/pkgs/development/python-modules/linear-garage-door/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "linear-garage-door";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-hWWJgZnEItYaSxka7zBHPeVlTEiOqRnA2vg6/MvpJGE=";
> +  };
> +
> +  postPatch = ''
> +    sed -i "/--cov/d" pyproject.toml
> +    sed -i "/--no-cov/d" pyproject.toml

```suggestion
    sed -i pyproject.toml \
      -e "/--cov/d" \
      -e "/--no-cov/d"
```
we can combine this
