From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 22:33:37 +0000
Message-ID: <371449.rc1907938677@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.81af87439337@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.81af87439337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1907938677
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pandas
> +    matplotlib
> +    requests
> +    cvxopt
> +    biosppy
> +  ];
> +
> +  # Passing tests do not meet coverage criteria

Note that Python packages shouldn't run `pytest-cov`. Not sure how it's getting into the closure here, but best to patch it out by adding `pytest-cov-stubs` to `nativeCheckInputs`. In that case, it could be possible to enable the tests.
