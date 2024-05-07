From: "Rconybea" <Rconybea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Tue, 07 May 2024 04:11:17 +0000
Message-ID: <309426.rc1591787621@nixpkgs.nixlore.dev>
In-Reply-To: <309426.rc1590575869@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.rc1590575869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1591787621
X-GitHub-Login: Rconybea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ sphinx ditaa ];
> +
> +  # no tests provided
> +  doCheck = false;
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  unittestFlagsArray = [ "-s" "tests" ];

Although sphinxcontrib-ditaa fails pythonImportsCheck,  it still works (as I assume the other sphinxcontrib modules do) when used from an environment alongside sphinx.  Maybe python module wrapping magic has something to do with this...
