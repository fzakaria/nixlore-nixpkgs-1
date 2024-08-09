From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Fri, 09 Aug 2024 03:20:52 +0000
Message-ID: <331174.rc1710634479@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1706571222@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1706571222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1710634479
X-GitHub-Login: greg-hellings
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

I've updated it, but I'm curious as to why the prejudice against the existing replace. Since I'm simply removing a value that shouldn't be present, why do we want this to fail if upstream should remove it already?
