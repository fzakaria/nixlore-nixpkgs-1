From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 18:25:01 +0000
Message-ID: <381975.c2661035775@nixpkgs.nixlore.dev>
In-Reply-To: <381975@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#issuecomment-2661035775
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like umu also has some tests. I don't want to block this PR on it, but it'd be nice for those to also be part of the package.

Added a check phase using `pytestCheckHook`.

I had to disable 5/97 tests and configure a writable `$HOME`. When building the latest upstream `main`, this was reduced to 3 tests as `test_env_vars_none` & `test_env_vars_wine` were working

Not sure how much of the 5 skipped tests are upstream issues vs environment issues.

Build log with all tests enabled:
```
this derivation will be built:
  /nix/store/l6a4c48flnhd8r0h1nbjvn4479vnf5mj-python3.12-umu-launcher-unwrapped-1.2.3.drv
building '/nix/store/l6a4c48flnhd8r0h1nbjvn4479vnf5mj-python3.12-umu-launcher-unwrapped-1.2.3.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/79rjb75j20px6rlhh3bwy9nl9zaf3ljy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/umu/umu_util.py"
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure.sh
./configure.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
configure flags: --prefix=/nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3 --use-system-pyzstd --use-system-urllib
:: Created ./Makefile, now run "make" to build.
Running phase: buildPhase
build flags: SHELL=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash PYTHONDIR=\$\(PREFIX\)/lib/python3.12/site-packages PYTHON_INTERPRETER=/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 RELEASEDIR=umu-launcher-unwrapped-1.2.3 SHELL_INTERPRETER=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash
/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash: line 1: git: command not found
:: Building umu 
/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 -m build --wheel --skip-dependency-check --no-isolation --outdir=builddir
* Building wheel...
Successfully built umu_launcher-1.2.3-py3-none-any.whl
touch builddir/.build-umu-dist
:: Building umu man pages 
scdoc < docs/umu.1.scd > builddir/umu.1
scdoc < docs/umu.5.scd > builddir/umu.5
touch builddir/.build-umu-docs
:: Building umu-launcher 
sed 's|##INSTALL_PATH##|/nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/bin/umu-run|g' umu/umu-launcher/umu-run.in > builddir/umu-launcher-run
touch builddir/.build-umu-launcher
:: Building vendored dependencies 
touch builddir/.build-umu-vendored
:: Building delta dependencies 
cargo build -r --target-dir builddir
   Compiling target-lexicon v0.12.16
   Compiling version_check v0.9.5
   Compiling typenum v1.17.0
   Compiling proc-macro2 v1.0.92
   Compiling once_cell v1.20.2
   Compiling unicode-ident v1.0.14
   Compiling semver v1.0.24
   Compiling cfg-if v1.0.0
   Compiling cpufeatures v0.2.16
   Compiling base64ct v1.6.0
   Compiling autocfg v1.4.0
   Compiling libc v0.2.169
   Compiling pem-rfc7468 v0.7.0
   Compiling generic-array v0.14.7
   Compiling rustc_version v0.4.1
   Compiling memoffset v0.9.1
   Compiling subtle v2.6.1
   Compiling heck v0.5.0
   Compiling signature v2.2.0
   Compiling ed25519 v2.2.3
   Compiling quote v1.0.38
   Compiling curve25519-dalek v4.1.3
   Compiling pyo3-build-config v0.23.4
   Compiling indoc v2.0.5
   Compiling syn v2.0.96
   Compiling unindent v0.2.3
   Compiling rand_core v0.6.4
   Compiling zeroize v1.8.1
   Compiling base16ct v0.2.0
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling inout v0.1.3
   Compiling cipher v0.4.4
   Compiling digest v0.10.7
   Compiling pyo3-macros-backend v0.23.4
   Compiling pyo3-ffi v0.23.4
   Compiling pyo3 v0.23.4
   Compiling sha2 v0.10.8
   Compiling ssh-encoding v0.2.0
   Compiling ssh-cipher v0.2.0
   Compiling curve25519-dalek-derive v0.1.1
   Compiling ed25519-dalek v2.1.1
   Compiling ssh-key v0.6.7
   Compiling pyo3-macros v0.23.4
   Compiling umu v0.1.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 36.83s
touch builddir/.build-umu-delta
buildPhase completed in 38 seconds
Running phase: installPhase
install flags: SHELL=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash PYTHONDIR=\$\(PREFIX\)/lib/python3.12/site-packages PYTHON_INTERPRETER=/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 RELEASEDIR=umu-launcher-unwrapped-1.2.3 SHELL_INTERPRETER=/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash install
/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash: line 1: git: command not found
:: Installing umu 
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/lib/python3.12/site-packages/umu
/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 -m installer builddir/umu_launcher*.whl --prefix=/nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3
:: Installing delta dependencies 
install -m755 builddir/release/libumu_delta.so /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/lib/python3.12/site-packages/umu/umu_delta.cpython-312-x86_64-linux-gnu.so
:: Installing umu man pages 
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/man/man1
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/man/man5
install -m644 builddir/umu.1 /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/man/man1/umu.1
install -m644 builddir/umu.5 /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/man/man5/umu.5
:: Installing umu-launcher 
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/steam/compatibilitytools.d/umu-launcher
install -Dm 644 umu/umu-launcher/compatibilitytool.vdf -t /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/steam/compatibilitytools.d/umu-launcher
install -Dm 644 umu/umu-launcher/toolmanifest.vdf      -t /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/steam/compatibilitytools.d/umu-launcher
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/steam/compatibilitytools.d/umu-launcher
install -Dm 755 builddir/umu-launcher-run /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/steam/compatibilitytools.d/umu-launcher/umu-run
:: Installing subprojects 
install -d /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/lib/python3.12/site-packages/umu/_vendor
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3
shrinking /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/lib/python3.12/site-packages/umu/umu_delta.cpython-312-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3...
gzipping man pages under /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/share/man/
patching script interpreter paths in /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3
stripping (with command strip and flags -S -p) in  /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/lib /nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/bin
Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
wrapping `/nix/store/9xdghg7pjlnjxg3s7ri4n5hbcb9ghpy8-python3.12-umu-launcher-unwrapped-1.2.3/bin/umu-run'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no installcheck target in Makefile, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
plugins: anyio-4.8.0
collected 102 items                                                            

umu/umu_test.py ..............F..F.............F.F..sssss............... [ 54%]
..............................................                           [100%]

=================================== FAILURES ===================================
_____________________ TestGameLauncher.test_env_vars_none ______________________

self = <umu.umu_test.TestGameLauncher testMethod=test_env_vars_none>

    def test_env_vars_none(self):
        """Tests check_env when setting no env vars.
    
        GAMEID should be the only strictly required env var
        """
        with (
            self.assertRaisesRegex(ValueError, "GAMEID"),
            ThreadPoolExecutor() as thread_pool,
        ):
>           umu_run.check_env(self.env, thread_pool)

umu/umu_test.py:3572: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
umu/umu_run.py:149: in check_env
    get_umu_proton(env, session_pools)
umu/umu_proton.py:71: in get_umu_proton
    assets = _fetch_releases(session_pools)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _fetch_releases(
        session_pools: SessionPools,
    ) -> tuple[tuple[str, str], tuple[str, str]] | tuple[()]:
        """Fetch the latest releases from the Github API."""
        resp: BaseHTTPResponse
        digest_asset: tuple[str, str]
        proton_asset: tuple[str, str]
        releases: list[dict[str, Any]]
>       _, http_pool = session_pools
E       TypeError: cannot unpack non-iterable ThreadPoolExecutor object

umu/umu_proton.py:145: TypeError
----------------------------- Captured stderr call -----------------------------
INFO: No GAMEID set, using umu-default
_____________________ TestGameLauncher.test_env_vars_wine ______________________

self = <umu.umu_test.TestGameLauncher testMethod=test_env_vars_wine>

    def test_env_vars_wine(self):
        """Test check_env when setting only $WINEPREFIX."""
        with (
            self.assertRaisesRegex(ValueError, "GAMEID"),
            ThreadPoolExecutor() as thread_pool,
        ):
            os.environ["WINEPREFIX"] = self.test_file
>           umu_run.check_env(self.env, thread_pool)

umu/umu_test.py:3561: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
umu/umu_run.py:149: in check_env
    get_umu_proton(env, session_pools)
umu/umu_proton.py:71: in get_umu_proton
    assets = _fetch_releases(session_pools)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def _fetch_releases(
        session_pools: SessionPools,
    ) -> tuple[tuple[str, str], tuple[str, str]] | tuple[()]:
        """Fetch the latest releases from the Github API."""
        resp: BaseHTTPResponse
        digest_asset: tuple[str, str]
        proton_asset: tuple[str, str]
        releases: list[dict[str, Any]]
>       _, http_pool = session_pools
E       TypeError: cannot unpack non-iterable ThreadPoolExecutor object

umu/umu_proton.py:145: TypeError
----------------------------- Captured stderr call -----------------------------
INFO: No GAMEID set, using umu-default
____________________ TestGameLauncher.test_game_drive_empty ____________________

self = <umu.umu_test.TestGameLauncher testMethod=test_game_drive_empty>

    def test_game_drive_empty(self):
        """Test enable_steam_game_drive.
    
        WINE prefixes can be created by passing an empty string
        Example:
        WINEPREFIX= PROTONPATH= GAMEID= umu-run ""
    
        During this process, we attempt to prepare setting up game drive and
        set the values for STEAM_RUNTIME_LIBRARY_PATH and
        STEAM_COMPAT_INSTALL_PATHS
    
        The resulting value of those variables should be colon delimited
        string with no leading colons and contain only /usr/lib or /usr/lib32
    
        Ignores LD_LIBRARY_PATH, relevant to Game Drive, which is sourced in
        Ubuntu and maybe its derivatives
        """
        args = None
        result_gamedrive = None
        # Expected library paths for the container runtime framework
        Path(self.test_file + "/proton").touch()
    
        # Replicate main's execution and test up until enable_steam_game_drive
        with patch("sys.argv", ["", ""]), ThreadPoolExecutor() as thread_pool:
            os.environ["WINEPREFIX"] = self.test_file
            os.environ["PROTONPATH"] = self.test_file
            os.environ["GAMEID"] = self.test_file
            os.environ["STORE"] = self.test_file
            # Args
            args = __main__.parse_args()
            # Config
            umu_run.check_env(self.env, thread_pool)
            # Prefix
            umu_run.setup_pfx(self.env["WINEPREFIX"])
            # Env
            umu_run.set_env(self.env, args)
    
            # Some distributions source this variable (e.g. Ubuntu) and will
            # be added to the result of STEAM_RUNTIME_LIBRARY_PATH
            # Only test the case without it set
            if "LD_LIBRARY_PATH" in os.environ:
                os.environ.pop("LD_LIBRARY_PATH")
    
            # Game drive
            result_gamedrive = umu_run.enable_steam_game_drive(self.env)
    
        # Ubuntu sources this variable and will be added once game drive is
        # enabled. Just test the case without it
        if "LD_LIBRARY_PATH" in os.environ:
            os.environ.pop("LD_LIBRARY_PATH")
    
        for key, val in self.env.items():
            os.environ[key] = val
    
        # Game drive
        self.assertTrue(result_gamedrive is self.env, "Expected the same reference")
>       self.assertTrue(
            self.env["STEAM_RUNTIME_LIBRARY_PATH"],
            "Expected two elements in STEAM_RUNTIME_LIBRARY_PATHS",
        )
E       AssertionError: '' is not true : Expected two elements in STEAM_RUNTIME_LIBRARY_PATHS

umu/umu_test.py:2077: AssertionError
________________ TestGameLauncher.test_game_drive_libpath_empty ________________

self = <umu.umu_test.TestGameLauncher testMethod=test_game_drive_libpath_empty>

    def test_game_drive_libpath_empty(self):
        """Test enable_steam_game_drive when LD_LIBRARY_PATH is empty.
    
        Distributions or GUI launchers may set the LD_LIBRARY_PATH environment
        variable to reference their own runtime library paths. In the case for
        Flatpaks, if this variable is not declared and set with paths in the
        manifest then it's observed that the default is an empty string. As a
        result, the current working directory will be added to the
        STEAM_RUNTIME_LIBRARY_PATH result.
        """
        args = None
        result_gamedrive = None
        Path(self.test_file + "/proton").touch()
    
        # Replicate main's execution and test up until enable_steam_game_drive
        with patch("sys.argv", ["", ""]):
            os.environ["WINEPREFIX"] = self.test_file
            os.environ["PROTONPATH"] = self.test_file
            os.environ["GAMEID"] = self.test_file
            os.environ["STORE"] = self.test_file
            # Args
            args = __main__.parse_args()
            # Config
            umu_run.check_env(self.env, self.test_session_pools)
            # Prefix
            umu_run.setup_pfx(self.env["WINEPREFIX"])
            # Env
            umu_run.set_env(self.env, args)
    
            if "LD_LIBRARY_PATH" in os.environ:
                os.environ.pop("LD_LIBRARY_PATH")
    
            # Flatpak defaults to an empty string
            paths = ""
            os.environ["LD_LIBRARY_PATH"] = paths
    
            # Game drive
            result_gamedrive = umu_run.enable_steam_game_drive(self.env)
    
        for key, val in self.env.items():
            os.environ[key] = val
    
        # Game drive
        self.assertTrue(result_gamedrive is self.env, "Expected the same reference")
>       self.assertTrue(
            self.env["STEAM_RUNTIME_LIBRARY_PATH"],
            "Expected two elements in STEAM_RUNTIME_LIBRARY_PATHS",
        )
E       AssertionError: '' is not true : Expected two elements in STEAM_RUNTIME_LIBRARY_PATHS

umu/umu_test.py:1914: AssertionError
=========================== short test summary info ============================
FAILED umu/umu_test.py::TestGameLauncher::test_env_vars_none - TypeError: cannot unpack non-iterable ThreadPoolExecutor object
FAILED umu/umu_test.py::TestGameLauncher::test_env_vars_wine - TypeError: cannot unpack non-iterable ThreadPoolExecutor object
FAILED umu/umu_test.py::TestGameLauncher::test_game_drive_empty - AssertionError: '' is not true : Expected two elements in STEAM_RUNTIME_LIB...
FAILED umu/umu_test.py::TestGameLauncher::test_game_drive_libpath_empty - AssertionError: '' is not true : Expected two elements in STEAM_RUNTIME_LIB...
=================== 4 failed, 93 passed, 5 skipped in 2.14s ====================
```
