From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-pkg-config: init at 0.1.0
Date: Tue, 15 Jul 2025 11:21:49 +0000
Message-ID: <411341.rc2207202883@nixpkgs.nixlore.dev>
In-Reply-To: <411341.rc2207165458@nixpkgs.nixlore.dev>
References: <411341@nixpkgs.nixlore.dev> <411341.rc2207165458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411341#discussion_r2207202883
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-pkg-config/default.nix b/pkgs/development/python-modules/colcon-pkg-config/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pylint
> +    pytest-cov

This produced the following:
```sh
warning: Git tree '/home/ulysses/projects/nix/nixpkgs' is dirty
these 2 derivations will be built:
  /nix/store/s0x4kmg6fk3cyzhapkqjcajafakcy2s5-python3.13-colcon-core-0.19.0.drv
  /nix/store/843i3yf8459mf6rbsn0gni2dg568scs1-python3.13-colcon-pkg-config-0.1.0.drv
building '/nix/store/s0x4kmg6fk3cyzhapkqjcajafakcy2s5-python3.13-colcon-core-0.19.0.drv'...
error: builder for '/nix/store/s0x4kmg6fk3cyzhapkqjcajafakcy2s5-python3.13-colcon-core-0.19.0.drv' failed with exit code 1;
       last 25 log lines:
       >                 '    print("Hello, World!")\n'
       >             )
       >
       >             src_base = Path(python_build_task.context.args.path)
       >
       >             source_files_before = set(src_base.rglob('*'))
       >             rc = event_loop.run_until_complete(python_build_task.build())
       > >           assert not rc
       > E           assert not 1
       >
       > test/test_build_python.py:146: AssertionError
       > =========================== short test summary info ============================
       > FAILED test/test_build_python.py::test_build_package[False-False-False-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[False-False-False-True] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[False-True-False-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[False-True-False-True] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[False-True-True-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[False-True-True-True] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-False-False-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-False-False-True] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-True-False-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-True-False-True] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-True-True-False] - assert not 1
       > FAILED test/test_build_python.py::test_build_package[True-True-True-True] - assert not 1
       > ================== 12 failed, 185 passed, 5 skipped in 16.76s ==================
       For full logs, run:
         nix log /nix/store/s0x4kmg6fk3cyzhapkqjcajafakcy2s5-python3.13-colcon-core-0.19.0.drv
error: 1 dependencies of derivation '/nix/store/843i3yf8459mf6rbsn0gni2dg568scs1-python3.13-colcon-pkg-config-0.1.0.drv' failed to build
```
