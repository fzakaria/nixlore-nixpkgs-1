From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bunch: drop
Date: Mon, 26 May 2025 06:49:32 +0000
Message-ID: <410862.rc2106671574@nixpkgs.nixlore.dev>
In-Reply-To: <410862.patch.3153fa49db2f@nixpkgs.nixlore.dev>
References: <410862@nixpkgs.nixlore.dev> <410862.patch.3153fa49db2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410862#discussion_r2106671574
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bunch/default.nix b/pkgs/development/python-modules/bunch/default.nix
> @@ -3,30 +3,29 @@
> [...]
> -  '';
> +  build-system = [ setuptools ];
>  
> -  # No real tests available
> -  doCheck = false;
> +  checkPhase = ''
> +    ${python.interpreter} -m doctest bunch/test.py
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} -m doctest bunch/test.py
    runHook postCheck
  '';
```
