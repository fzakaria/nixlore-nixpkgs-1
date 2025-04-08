From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 06:30:18 +0000
Message-ID: <396754.rc2032478871@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2030710450@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2030710450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032478871
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pyyaml,
> +  empy,
> +  distlib,
> +  packaging,
> +}:
> +buildPythonPackage rec {
> +  pname = "colcon-core";
> +  version = "0.19.0";

The problem is that it doesn't build anymore when I add this line. That's the error:

```sh
warning: Git tree '/home/ulysses/projects/nix/colcon' is dirty
this derivation will be built:
  /nix/store/v38fd775jlgfcsfl73jfzbmx66xzf3qq-python3.12-colcon-core-0.19.0.drv
building '/nix/store/v38fd775jlgfcsfl73jfzbmx66xzf3qq-python3.12-colcon-core-0.19.0.drv'...
error: builder for '/nix/store/v38fd775jlgfcsfl73jfzbmx66xzf3qq-python3.12-colcon-core-0.19.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'colcon_core/task/python/template/sitecustomize.py.em'
       > adding 'colcon_core/task/python/test/__init__.py'
       > adding 'colcon_core/task/python/test/pytest.py'
       > adding 'colcon_core/task/python/test/setuppy_test.py'
       > adding 'colcon_core/verb/__init__.py'
       > adding 'colcon_core/verb/build.py'
       > adding 'colcon_core/verb/test.py'
       > adding 'colcon_core-0.19.0.dist-info/LICENSE'
       > adding 'colcon_core-0.19.0.dist-info/METADATA'
       > adding 'colcon_core-0.19.0.dist-info/WHEEL'
       > adding 'colcon_core-0.19.0.dist-info/entry_points.txt'
       > adding 'colcon_core-0.19.0.dist-info/top_level.txt'
       > adding 'colcon_core/task/python/colcon_distutils_commands/colcon_distutils_commands-0.0.0.dist-info/METADATA'
       > adding 'colcon_core/task/python/colcon_distutils_commands/colcon_distutils_commands-0.0.0.dist-info/entry_points.txt'
       > adding 'colcon_core-0.19.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built colcon_core-0.19.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for colcon_core-0.19.0-py3-none-any.whl
       >   - pytest-cov not installed
       >   - pytest-repeat not installed
       >   - pytest-rerunfailures not installed
       For full logs, run 'nix log /nix/store/v38fd775jlgfcsfl73jfzbmx66xzf3qq-python3.12-colcon-core-0.19.0.drv'.
```
