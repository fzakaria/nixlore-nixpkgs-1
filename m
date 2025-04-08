From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 07:25:51 +0000
Message-ID: <396754.rc2032566145@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2032532749@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2032532749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032566145
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    python-dateutil
> +    pyyaml
> +  ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +    pytest-repeat
> +    pytest-rerunfailures

this produces the following:
```sh
warning: Git tree '/home/ulysses/projects/nix/colcon' is dirty
this derivation will be built:
  /nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv
building '/nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv'...
error: builder for '/nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for colcon_core-0.19.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed colcon_core-0.19.0-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0
       > checking for references to /build/ in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0...
       > patching script interpreter paths in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0
       > stripping (with command strip and flags -S -p) in  /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/lib /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist
       > checking for references to /build/ in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist...
       > patching script interpreter paths in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist
       > Rewriting #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12 to #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9
       > wrapping `/nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin/colcon'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin/colcon-core was not found, or is not an executable
       For full logs, run 'nix log /nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv'.
warning: Git tree '/home/ulysses/projects/nix/colcon' is dirty
this derivation will be built:
  /nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv
building '/nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv'...
error: builder for '/nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for colcon_core-0.19.0-py3-none-any.whl
       > Finished executing pythonRuntimeDepsCheck
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed colcon_core-0.19.0-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0
       > checking for references to /build/ in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0...
       > patching script interpreter paths in /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0
       > stripping (with command strip and flags -S -p) in  /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/lib /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist
       > checking for references to /build/ in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist...
       > patching script interpreter paths in /nix/store/q86g8mwna9saxw1dg7dwpj143vp2z6qg-python3.12-colcon-core-0.19.0-dist
       > Rewriting #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12 to #!/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9
       > wrapping `/nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin/colcon'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/w677dd6slla99qv754cddlgsi9znd8gp-python3.12-colcon-core-0.19.0/bin/colcon-core was not found, or is not an executable
       For full logs, run 'nix log /nix/store/iw46fzwfpdc866rxf0m61zygw754pq0i-python3.12-colcon-core-0.19.0.drv'.
```
