From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Fri, 09 Aug 2024 06:15:07 +0000
Message-ID: <331174.rc1710820494@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1706571222@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1706571222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1710820494
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dependencies = [ pathos ];
> +
> +  pythonRemoveDeps = [ "sphinx-rtd-theme" ];
> +
> +  # setup.py requires pytest-runner for setuptools, which is wrong
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '"pytest-runner",' ""

That means we have to update our Nix code. This can even be considered, to some extent, as a security issue in case something fails while there are has been no version bump.
