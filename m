From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] nixos-rebuild-ng: implement --build-host
Date: Fri, 29 Nov 2024 20:13:58 +0000
Message-ID: <360215.patch.f7266986d371@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/f7266986d371f814f9f5ab16b228d242aa05e51e
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/__init__.py             |  71 ++++++++----
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  66 ++++++++++-
 .../src/nixos_rebuild/process.py              |   7 +-
 .../nixos-rebuild-ng/src/tests/test_main.py   |  99 ++++++++++++++++-
 .../ni/nixos-rebuild-ng/src/tests/test_nix.py | 103 +++++++++++++++++-
 5 files changed, 317 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index b53d59f037f7..cff4f4f7c945 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -87,7 +87,7 @@ def get_parser() -> tuple[argparse.ArgumentParser, dict[str, argparse.ArgumentPa
     main_parser.add_argument("--ask-sudo-password", action="store_true")
     main_parser.add_argument("--use-remote-sudo", action="store_true")  # deprecated
     main_parser.add_argument("--no-ssh-tty", action="store_true")  # deprecated
-    # parser.add_argument("--build-host")  # TODO
+    main_parser.add_argument("--build-host")
     main_parser.add_argument("--target-host")
     main_parser.add_argument("action", choices=Action.values(), nargs="?")
 
@@ -135,15 +135,11 @@ def parse_args(
     if args.action == Action.EDIT.value and (args.file or args.attr):
         parser.error("--file and --attr are not supported with 'edit'")
 
-    if args.target_host and args.action not in (
+    if (args.target_host or args.build_host) and args.action not in (
         Action.SWITCH.value,
         Action.BOOT.value,
-        Action.TEST.value,
-        Action.BUILD.value,
-        Action.DRY_BUILD.value,
-        Action.DRY_ACTIVATE.value,
     ):
-        parser.error(f"--target-host is not supported with '{args.action}'")
+        parser.error(f"--target-host/--build-host is not supported with '{args.action}'")
 
     if args.flake and (args.file or args.attr):
         parser.error("--flake cannot be used with --file or --attr")
@@ -170,6 +166,7 @@ def execute(argv: list[str]) -> None:
     atexit.register(cleanup_ssh, tmpdir_path)
 
     profile = Profile.from_arg(args.profile_name)
+    build_host = Remote.from_arg(args.build_host, False, tmpdir_path)
     target_host = Remote.from_arg(args.target_host, args.ask_sudo_password, tmpdir_path)
     build_attr = BuildAttr.from_arg(args.attr, args.file)
     flake = Flake.from_arg(args.flake, target_host)
@@ -197,25 +194,55 @@ def execute(argv: list[str]) -> None:
                 path_to_config = nix.rollback(profile, target_host, sudo=args.sudo)
             else:
                 if flake:
-                    path_to_config = nix.nixos_build_flake(
-                        "toplevel",
-                        flake,
-                        no_link=True,
-                        **flake_build_flags,
-                    )
+                    if build_host:
+                        path_to_config = nix.nixos_remote_build_flake(
+                            "toplevel",
+                            flake,
+                            build_host,
+                            flake_build_flags=flake_build_flags,
+                            copy_flags=copy_flags,
+                            build_flags=build_flags,
+                        )
+                    else:
+                        path_to_config = nix.nixos_build_flake(
+                            "toplevel",
+                            flake,
+                            no_link=True,
+                            **flake_build_flags,
+                        )
                 else:
-                    path_to_config = nix.nixos_build(
-                        "system",
-                        build_attr,
-                        no_out_link=True,
-                        **build_flags,
-                    )
-                nix.copy_closure(path_to_config, target_host, None, **copy_flags)
-                nix.set_profile(profile, path_to_config, target_host, sudo=args.sudo)
+                    if build_host:
+                        path_to_config = nix.nixos_remote_build(
+                            "system",
+                            build_attr,
+                            build_host,
+                            instantiate_flags=common_flags,
+                            copy_flags=copy_flags,
+                            build_flags=build_flags,
+                        )
+                    else:
+                        path_to_config = nix.nixos_build(
+                            "system",
+                            build_attr,
+                            no_out_link=True,
+                            **build_flags,
+                        )
+                nix.copy_closure(
+                    path_to_config,
+                    to_host=target_host,
+                    from_host=None,
+                    **copy_flags,
+                )
+                nix.set_profile(
+                    profile,
+                    path_to_config,
+                    target_host=target_host,
+                    sudo=args.sudo,
+                )
             nix.switch_to_configuration(
                 path_to_config,
                 action,
-                target_host,
+                target_host=target_host,
                 sudo=args.sudo,
                 specialisation=args.specialisation,
                 install_bootloader=args.install_bootloader,
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index b129a65d1cf3..2f86bf02faa6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -244,7 +244,7 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
 def nixos_build(
     attr: str,
     build_attr: BuildAttr,
-    **nix_flags: Args,
+    **build_flags: Args,
 ) -> Path:
     """Build NixOS attribute using classic Nix.
 
@@ -255,7 +255,7 @@ def nixos_build(
         build_attr.path,
         "--attr",
         f"{'.'.join(x for x in [build_attr.attr, attr] if x)}",
-        *dict_to_flags(nix_flags),
+        *dict_to_flags(build_flags),
     ]
     r = run_wrapper(run_args, stdout=PIPE)
     return Path(r.stdout.strip())
@@ -264,7 +264,7 @@ def nixos_build(
 def nixos_build_flake(
     attr: str,
     flake: Flake,
-    **flake_flags: Args,
+    **flake_build_flags: Args,
 ) -> Path:
     """Build NixOS attribute using Flakes.
 
@@ -276,12 +276,70 @@ def nixos_build_flake(
         "build",
         "--print-out-paths",
         f"{flake}.config.system.build.{attr}",
-        *dict_to_flags(flake_flags),
+        *dict_to_flags(flake_build_flags),
     ]
     r = run_wrapper(run_args, stdout=PIPE)
     return Path(r.stdout.strip())
 
 
+def nixos_remote_build(
+    attr: str,
+    build_attr: BuildAttr,
+    build_host: Remote | None,
+    build_flags: dict[str, Args] | None = None,
+    instantiate_flags: dict[str, Args] | None = None,
+    copy_flags: dict[str, Args] | None = None,
+) -> Path:
+    r = run_wrapper(
+        [
+            "nix-instantiate",
+            "--raw",
+            build_attr.path,
+            "--attr",
+            f"{'.'.join(x for x in [build_attr.attr, attr] if x)}",
+            *dict_to_flags(instantiate_flags or {}),
+        ],
+        stdout=PIPE,
+    )
+    drv = Path(r.stdout.strip())
+    copy_closure(drv, to_host=build_host, from_host=None, **(copy_flags or {}))
+    r = run_wrapper(
+        ["nix-store", "--realise", drv, *dict_to_flags(build_flags or {})],
+        remote=build_host,
+        stdout=PIPE,
+    )
+    return Path(r.stdout.strip())
+
+
+def nixos_remote_build_flake(
+    attr: str,
+    flake: Flake,
+    build_host: Remote,
+    flake_build_flags: dict[str, Args] | None = None,
+    copy_flags: dict[str, Args] | None = None,
+    build_flags: dict[str, Args] | None = None,
+) -> Path:
+    r = run_wrapper(
+        [
+            "nix",
+            *FLAKE_FLAGS,
+            "eval",
+            "--raw",
+            f"{flake}.config.system.build.{attr}.drvPath",
+            *dict_to_flags(flake_build_flags or {}),
+        ],
+        stdout=PIPE,
+    )
+    drv = Path(r.stdout.strip())
+    copy_closure(drv, to_host=build_host, from_host=None, **(copy_flags or {}))
+    r = run_wrapper(
+        ["nix-store", "--realise", drv, *dict_to_flags(build_flags or {})],
+        remote=build_host,
+        stdout=PIPE,
+    )
+    return Path(r.stdout.strip())
+
+
 def repl(attr: str, build_attr: BuildAttr, **nix_flags: Args) -> None:
     run_args = ["nix", "repl", "--file", build_attr.path]
     if build_attr.attr:
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 945a1154ee1b..ed51f1e87937 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -98,7 +98,12 @@ def run_wrapper(
         if sudo:
             args = ["sudo", *args]
 
-    logger.debug("calling run with args=%s, extra_env=%s", args, extra_env)
+    logger.debug(
+        "calling run with args=%s, kwargs=%s, extra_env=%s",
+        args,
+        kwargs,
+        extra_env,
+    )
 
     try:
         return subprocess.run(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 8bb624a44c30..020fbe0a8cd3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -218,7 +218,7 @@ def test_execute_nix_switch_flake(mock_run: Any, tmp_path: Path) -> None:
 @patch.dict(nr.process.os.environ, {}, clear=True)
 @patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
 @patch(get_qualified_name(nr.TemporaryDirectory, nr))  # can't autospec
-def test_execute_nix_switch_flake_remote(
+def test_execute_nix_switch_flake_target_host(
     mock_tmpdir: Any,
     mock_run: Any,
     tmp_path: Path,
@@ -316,6 +316,103 @@ def test_execute_nix_switch_flake_remote(
     )
 
 
+@patch.dict(nr.process.os.environ, {}, clear=True)
+@patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
+@patch(get_qualified_name(nr.TemporaryDirectory, nr))  # can't autospec
+def test_execute_nix_switch_flake_build_host(
+    mock_tmpdir: Any,
+    mock_run: Any,
+    tmp_path: Path,
+) -> None:
+    config_path = tmp_path / "test"
+    config_path.touch()
+    mock_run.side_effect = [
+        # nixos_build_flake
+        CompletedProcess([], 0, str(config_path)),
+        CompletedProcess([], 0),
+        CompletedProcess([], 0, str(config_path)),
+        # set_profile
+        CompletedProcess([], 0),
+        # copy_closure
+        CompletedProcess([], 0),
+        # switch_to_configuration
+        CompletedProcess([], 0),
+    ]
+    mock_tmpdir.return_value.name = "/tmp/test"
+
+    nr.execute(
+        [
+            "nixos-rebuild",
+            "switch",
+            "--flake",
+            "/path/to/config#hostname",
+            "--use-remote-sudo",
+            "--build-host",
+            "user@localhost",
+        ]
+    )
+
+    assert mock_run.call_count == 5
+    mock_run.assert_has_calls(
+        [
+            call(
+                [
+                    "nix",
+                    "--extra-experimental-features",
+                    "nix-command flakes",
+                    "eval",
+                    "--raw",
+                    "/path/to/config#nixosConfigurations.hostname.config.system.build.toplevel.drvPath",
+                ],
+                check=True,
+                stdout=PIPE,
+                **DEFAULT_RUN_KWARGS,
+            ),
+            call(
+                ["nix-copy-closure", "--to", "user@localhost", config_path],
+                check=True,
+                **DEFAULT_RUN_KWARGS,
+            ),
+            call(
+                [
+                    "ssh",
+                    "-o",
+                    "ControlMaster=auto",
+                    "-o",
+                    "ControlPath=/tmp/test/ssh-%n",
+                    "-o",
+                    "ControlPersist=60",
+                    "user@localhost",
+                    "--",
+                    "nix-store",
+                    "--realise",
+                    config_path,
+                ],
+                check=True,
+                stdout=PIPE,
+                **DEFAULT_RUN_KWARGS,
+            ),
+            call(
+                [
+                    "sudo",
+                    "nix-env",
+                    "-p",
+                    Path("/nix/var/nix/profiles/system"),
+                    "--set",
+                    config_path,
+                ],
+                check=True,
+                **DEFAULT_RUN_KWARGS,
+            ),
+            call(
+                ["sudo", config_path / "bin/switch-to-configuration", "switch"],
+                check=True,
+                **DEFAULT_RUN_KWARGS,
+            ),
+        ]
+    )
+
+
 @patch(get_qualified_name(nr.process.subprocess.run), autospec=True)
 def test_execute_switch_rollback(mock_run: Any, tmp_path: Path) -> None:
     nixpkgs_path = tmp_path / "nixpkgs"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
index 3d748732775b..c10aa7c28c5f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
@@ -254,13 +254,114 @@ def test_nixos_build(mock_run: Any, monkeypatch: Any) -> None:
         stdout=PIPE,
     )
 
-    n.nixos_build("attr", m.BuildAttr(Path("file"), "preAttr"))
+    assert n.nixos_build("attr", m.BuildAttr(Path("file"), "preAttr")) == Path(
+        "/path/to/file"
+    )
     mock_run.assert_called_with(
         ["nix-build", Path("file"), "--attr", "preAttr.attr"],
         stdout=PIPE,
     )
 
 
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
+)
+def test_nixos_remote_build_flake(mock_run: Any) -> None:
+    flake = m.Flake.parse(".#hostname")
+    build_host = m.Remote("user@host", ["--ssh", "opts"], None)
+
+    assert n.nixos_remote_build_flake(
+        "toplevel",
+        flake,
+        build_host,
+        flake_build_flags={"flake": True},
+        copy_flags={"copy": True},
+        build_flags={"build": True},
+    ) == Path("/path/to/file")
+    mock_run.assert_has_calls(
+        [
+            call(
+                [
+                    "nix",
+                    "--extra-experimental-features",
+                    "nix-command flakes",
+                    "eval",
+                    "--raw",
+                    ".#nixosConfigurations.hostname.config.system.build.toplevel.drvPath",
+                    "--flake",
+                ],
+                stdout=PIPE,
+            ),
+            call(
+                [
+                    "nix-copy-closure",
+                    "--copy",
+                    "--to",
+                    "user@host",
+                    Path("/path/to/file"),
+                ],
+                extra_env={"NIX_SSHOPTS": "--ssh opts"},
+                remote=None,
+            ),
+            call(
+                ["nix-store", "--realise", Path("/path/to/file"), "--build"],
+                remote=build_host,
+                stdout=PIPE,
+            ),
+        ]
+    )
+
+
+@patch(
+    get_qualified_name(n.run_wrapper, n),
+    autospec=True,
+    return_value=CompletedProcess([], 0, stdout=" \n/path/to/file\n "),
+)
+def test_nixos_remote_build(mock_run: Any, monkeypatch: Any) -> None:
+    build_host = m.Remote("user@host", ["--ssh", "opts"], None)
+    assert n.nixos_remote_build(
+        "attr",
+        m.BuildAttr("<nixpkgs/nixos>", None),
+        build_host,
+        build_flags={"build": True},
+        instantiate_flags={"inst": True},
+        copy_flags={"copy": True},
+    ) == Path("/path/to/file")
+    mock_run.assert_has_calls(
+        [
+            call(
+                [
+                    "nix-instantiate",
+                    "--raw",
+                    "<nixpkgs/nixos>",
+                    "--attr",
+                    "attr",
+                    "--inst",
+                ],
+                stdout=PIPE,
+            ),
+            call(
+                [
+                    "nix-copy-closure",
+                    "--copy",
+                    "--to",
+                    "user@host",
+                    Path("/path/to/file"),
+                ],
+                extra_env={"NIX_SSHOPTS": "--ssh opts"},
+                remote=None,
+            ),
+            call(
+                ["nix-store", "--realise", Path("/path/to/file"), "--build"],
+                remote=build_host,
+                stdout=PIPE,
+            ),
+        ]
+    )
+
+
 @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
 def test_repl(mock_run: Any) -> None:
     n.repl("attr", m.BuildAttr("<nixpkgs/nixos>", None), nix_flag=True)
