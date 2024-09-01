From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pysmi: 0.3.4 -> 1.4.4; python312Packages.pysnmp: 4.4.2 -> 6.2.5
Date: Sun, 01 Sep 2024 14:42:45 +0000
Message-ID: <338806.rc1740126385@nixpkgs.nixlore.dev>
In-Reply-To: <338806@nixpkgs.nixlore.dev>
References: <338806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338806#discussion_r1740126385
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmi/default.nix b/pkgs/development/python-modules/pysmi/default.nix
> @@ -1,29 +1,61 @@
> [...]
> +    ];
>  
> -  propagatedBuildInputs = [ ply ];
> +    pythonImportsCheck = [ "pysmi" ];
>  
> -  # Tests require pysnmp, which in turn requires pysmi => infinite recursion
> -  doCheck = false;
> +    passthru.tests.pytest = self.overridePythonAttrs { doCheck = true; };

```suggestion
    passthru.tests.pytest = pysmi.overridePythonAttrs { doCheck = true; };
```
wouldn't require as much refactoring
