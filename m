From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gudhi: 3.8.0 -> 3.9.0
Date: Mon, 05 Feb 2024 14:56:38 +0000
Message-ID: <279401.rc1478385462@nixpkgs.nixlore.dev>
In-Reply-To: <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
References: <279401@nixpkgs.nixlore.dev> <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279401#discussion_r1478385462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -19,37 +20,44 @@
> [...]
>      cd src/python
>    '';
>  
>    checkPhase = ''
> +    runHook preCheck
> +
>      rm -r gudhi
>      ${cmake}/bin/ctest --output-on-failure

To fix cross:

```suggestion
    ${buildPackages.cmake}/bin/ctest --output-on-failure
```
Also don't we have cmake in nativeBuildInputs already?

```suggestion
    ctest --output-on-failure
```
