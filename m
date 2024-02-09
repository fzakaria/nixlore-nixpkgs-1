From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-technove: init at 1.2.2
Date: Fri, 09 Feb 2024 10:07:18 +0000
Message-ID: <287427.rc1484111706@nixpkgs.nixlore.dev>
In-Reply-To: <287427.patch.e4ae4e18a8ab@nixpkgs.nixlore.dev>
References: <287427@nixpkgs.nixlore.dev> <287427.patch.e4ae4e18a8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287427#discussion_r1484111706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-technove/default.nix b/pkgs/development/python-modules/python-technove/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "pytechnove";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-kc5jR0IM2OagvmtqhicnBbrwrdk3E/iJhRIgUtKoirI=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn "--cov" ""

Why not
```suggestion
      --replace-fail "--cov" ""
```
?
