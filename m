From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pythreejs: init at 2.4.1
Date: Tue, 29 Apr 2025 14:46:41 +0000
Message-ID: <402804.rc2066739017@nixpkgs.nixlore.dev>
In-Reply-To: <402804.rc2066734874@nixpkgs.nixlore.dev>
References: <402804@nixpkgs.nixlore.dev> <402804.rc2066734874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402804#discussion_r2066739017
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythreejs/default.nix b/pkgs/development/python-modules/pythreejs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    jupyterlab
> +    setuptools
> +  ];
> +
> +  # It seems pythonRelaxDeps doesn't work for these
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "jupyterlab~=" "jupyterlab>="

As per the comment above, no (note `pythonRelaxDeps` generally doesn't work for `build-system`).
