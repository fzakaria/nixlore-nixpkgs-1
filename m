From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckdl: refactor; python3Packages.ckdl: init
Date: Sat, 12 Jul 2025 16:49:15 +0000
Message-ID: <421867.rc2202820059@nixpkgs.nixlore.dev>
In-Reply-To: <421867.patch.5650fc2d5f75@nixpkgs.nixlore.dev>
References: <421867@nixpkgs.nixlore.dev> <421867.patch.5650fc2d5f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421867#discussion_r2202820059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckdl/default.nix b/pkgs/development/python-modules/ckdl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python3 bindings/python/tests/ckdl_test.py

```suggestion
    ${python.interpreter} bindings/python/tests/ckdl_test.py
```
