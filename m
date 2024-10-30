From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.nicegui: init at 2.5.0
Date: Wed, 30 Oct 2024 04:22:33 +0000
Message-ID: <352189.rc1821848905@nixpkgs.nixlore.dev>
In-Reply-To: <352189.patch.9a6c27c1a5ea@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev> <352189.patch.9a6c27c1a5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189#discussion_r1821848905
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    repo = "nicegui";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-oT191QVpvE5xszgBFt3o4A2hU50zmzPUywmAQuKZ5OE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=30.3.0,<50" "setuptools"

```suggestion
      --replace-fail "setuptools>=30.3.0,<50" ""
```
same here
https://github.com/search?q=repo%3Azauberzeug%2Fnicegui%20setuptools&type=code
