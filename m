From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 11:59:38 +0000
Message-ID: <332685.rc1705411512@nixpkgs.nixlore.dev>
In-Reply-To: <332685.patch.1bf8aa366474@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.patch.1bf8aa366474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705411512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
> @@ -34,8 +35,7 @@ buildPythonPackage rec {
>  
>    checkPhase = ''
>      runHook preCheck
> -    ${xvfb-run}/bin/xvfb-run -s '-screen 0 800x600x24' \
> -      ${python.interpreter} nix_run_setup test
> +    ${xvfb-run}/bin/xvfb-run -s '-screen 0 800x600x24' pytest

```suggestion
    xvfb-run -s '-screen 0 800x600x24' pytest
```
that should be added to nativeCheckInputs
