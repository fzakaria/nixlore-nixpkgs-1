From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etebase: fix runtime crash due to wrong pydantic..
Date: Tue, 05 Mar 2024 20:36:48 +0000
Message-ID: <283319.rc1513472928@nixpkgs.nixlore.dev>
In-Reply-To: <283319.patch.fa34964ef195@nixpkgs.nixlore.dev>
References: <283319@nixpkgs.nixlore.dev> <283319.patch.fa34964ef195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283319#discussion_r1513472928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -29,32 +27,46 @@ buildPythonPackage rec {
> [...]
>  
>    passthru.updateScript = nix-update-script {};
> +  passthru.python = python;
> +  # PYTHONPATH of all dependencies used by the package
> +  passthru.pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
> +  passthru.tests = {
> +    nixosTest = nixosTests.etebase-server;
> +  };

```suggestion
  passthru = {
    updateScript = nix-update-script {};
    python = python;
    # PYTHONPATH of all dependencies used by the package
    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
    tests.nixosTest = nixosTests.etebase-server;
```
