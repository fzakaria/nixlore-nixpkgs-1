From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Fri, 22 Nov 2024 09:53:08 +0000
Message-ID: <352534.rc1853648038@nixpkgs.nixlore.dev>
In-Reply-To: <352534.patch.57b61bafd4ca@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev> <352534.patch.57b61bafd4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#discussion_r1853648038
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpymaxflow/default.nix b/pkgs/development/python-modules/numpymaxflow/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "masadcv";
> +    repo = "numpymaxflow";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-s1Pbab3vK0Co1KQev+/4+IRqyLzqUXBixz4b0ndq+5k=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "numpy==1.26.0" "numpy"

If this is not a build-system dependency, then it could be relaxed via `pythonRelaxDeps`
