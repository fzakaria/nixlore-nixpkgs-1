From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Tue, 01 Oct 2024 22:10:57 +0000
Message-ID: <318727.rc1783583998@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.4bd55f26ca28@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.4bd55f26ca28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1783583998
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangosaml2/default.nix b/pkgs/development/python-modules/djangosaml2/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonRelaxDeps = [ "defusedxml" ];
> +
> +  pythonImportsCheck = [ "djangosaml2" ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python tests/run_tests.py

```suggestion
    ${python.interpreter} tests/run_tests.py
```
