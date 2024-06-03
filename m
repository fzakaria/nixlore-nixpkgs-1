From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-slvs: init at 1.0.6
Date: Mon, 03 Jun 2024 12:56:10 +0000
Message-ID: <316751.rc1624415253@nixpkgs.nixlore.dev>
In-Reply-To: <316751.rc1623914759@nixpkgs.nixlore.dev>
References: <316751@nixpkgs.nixlore.dev> <316751.rc1623914759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1624415253
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ninja
> +    setuptools
> +    scikit-build
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {

Just check that it's importable, not run full test cases, right?

Something like

```nix
  checkPhase = ''
    python -c "import py_slvs"
  '';
```

Won't have a chance to dig into this until after work today
