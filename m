From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Mon, 23 Jun 2025 09:06:15 +0000
Message-ID: <418925.rc2161101058@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2161101058
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInputs = [ liblo ];
> +
> +  pythonImportsCheck = [ "pyliblo3" ];
> +
> +  checkPhase = ''
> +    python ./test/unit.py

```suggestion
    runHook preCheck
   ${python.interpreter} ./test/unit.py
   runHook postCheck
```
