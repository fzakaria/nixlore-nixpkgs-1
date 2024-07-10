From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Wed, 10 Jul 2024 20:39:12 +0000
Message-ID: <325625.rc1672952777@nixpkgs.nixlore.dev>
In-Reply-To: <325625.rc1672897991@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev> <325625.rc1672897991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1672952777
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pip_chill" ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/test_pip_chill.py \
> +      --replace-fail "pip_chill/cli.py" "${placeholder "out"}/bin/pip-chill"
> +  '';

Seems a better version then, smaller and uncoupled from specific files.
