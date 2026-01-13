From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datasketch: init at 1.9.0
Date: Tue, 13 Jan 2026 16:15:41 +0000
Message-ID: <424318.rc2687112540@nixpkgs.nixlore.dev>
In-Reply-To: <424318.r3656656690@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev> <424318.r3656656690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318#discussion_r2687112540
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybloomfiltermap3/default.nix b/pkgs/development/python-modules/pybloomfiltermap3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    setuptools
> +    cython
> +  ];
> +
> +  # tests are not discovered by pytestCheckHook
> +  nativeCheckInputs = [ pytest ];
> +  checkPhase = ''
> +    python -m tests

```suggestion
    runHook preCheck
    python -m tests
    runHook postCheck
```
