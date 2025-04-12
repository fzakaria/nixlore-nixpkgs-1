From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Sat, 12 Apr 2025 07:13:52 +0000
Message-ID: <397636.rc2040594124@nixpkgs.nixlore.dev>
In-Reply-To: <397636.rc2040390083@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.rc2040390083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040594124
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "colcon_notification"
> +  ];
> +
> +  pytestFlagsArray = [
> +    "--ignore=test/test_flake8.py"
> +    "--ignore=test/test_spell_check.py"

I've got the following:
```sh
this derivation will be built:
  /nix/store/byzaaq2s9m6my8ynjbg1cifxs629dngz-python3.13-colcon-notification-0.3.0.drv
building '/nix/store/byzaaq2s9m6my8ynjbg1cifxs629dngz-python3.13-colcon-notification-0.3.0.drv'...
error: builder for '/nix/store/byzaaq2s9m6my8ynjbg1cifxs629dngz-python3.13-colcon-notification-0.3.0.drv' failed with exit code 1;
       last 25 log lines:
       > Successfully installed colcon_notification-0.3.0-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/fva8a556wdgxnwljfw5sij7az54g8l4y-python3.13-colcon-notification-0.3.0
       > checking for references to /build/ in /nix/store/fva8a556wdgxnwljfw5sij7az54g8l4y-python3.13-colcon-notification-0.3.0...
       > patching script interpreter paths in /nix/store/fva8a556wdgxnwljfw5sij7az54g8l4y-python3.13-colcon-notification-0.3.0
       > stripping (with command strip and flags -S -p) in  /nix/store/fva8a556wdgxnwljfw5sij7az54g8l4y-python3.13-colcon-notification-0.3.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/4h3kcc1f87i74vg7h147lyvyvlzdr5xw-python3.13-colcon-notification-0.3.0-dist
       > checking for references to /build/ in /nix/store/4h3kcc1f87i74vg7h147lyvyvlzdr5xw-python3.13-colcon-notification-0.3.0-dist...
       > patching script interpreter paths in /nix/store/4h3kcc1f87i74vg7h147lyvyvlzdr5xw-python3.13-colcon-notification-0.3.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: colcon_notification
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path glob "test_spell_check.py" does not match any paths. Aborting
       For full logs, run:
         nix log /nix/store/byzaaq2s9m6my8ynjbg1cifxs629dngz-python3.13-colcon-notification-0.3.0.drv
```
