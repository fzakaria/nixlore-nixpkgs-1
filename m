From: "zubieta" <zubieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch 1.12.0
Date: Mon, 19 Aug 2024 06:37:18 +0000
Message-ID: <335561.c2295775239@nixpkgs.nixlore.dev>
In-Reply-To: <335561@nixpkgs.nixlore.dev>
References: <335561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335561#issuecomment-2295775239
X-GitHub-Login: zubieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way, it looks like the same patch that was used in poetry solves the `ps not found` issue, but the tests are still failing due to other issues.

```patch
diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index c3c760abafec..bbd4c5b5514a 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -5,6 +5,7 @@
 , cargo
 , git
 , uv
+, darwin
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -50,7 +51,9 @@ python3.pkgs.buildPythonApplication rec {
     pytest-mock
     pytest-xdist
     setuptools
-  ]);
+  ]) ++ lib.optionals stdenv.isDarwin [
+    darwin.ps
+  ];
 
   preCheck = ''
     export HOME=$(mktemp -d);
```

```
[user@system:~]$ nix-build
...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
FAILED tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config - AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
================= 61 failed, 1510 passed, 53 skipped in 28.31s =================
error: builder for '/nix/store/w740m5sswgrlpzwmkmld8wha7nnb7kkj-hatch-1.12.0.drv' failed with exit code 1;
```

Several of them seem to happen either because the executable is set, and the subprocess calls do not match the way the tests are set up. For example:

```
E       AssertionError: assert [call('pytest...2p32/bin/sh')] == [call('pytest..., shell=True)]
E
E         At index 0 diff: call('pytest tests', shell=True, executable='/nix/store/b34ianga4diikh0kymkpqwmvba0mmzf7-bash-5.2p32/bin/sh') != call('pytest tests', shell=True)
E         Use -v to get more diff
```
