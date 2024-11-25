From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] nixos-rebuild-ng: remove support for env in process.run_wrapper
Date: Mon, 25 Nov 2024 20:09:57 +0000
Message-ID: <359097.patch.f443299c5825@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/f443299c5825738a01d064635037684bb5a83fdd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/process.py              | 23 +++++++++----------
 .../src/tests/test_process.py                 | 16 ++-----------
 2 files changed, 13 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 22436cc621f5..68383a81fef7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -42,36 +42,35 @@ def run_wrapper(
     args: Sequence[str | bytes | os.PathLike[str] | os.PathLike[bytes]],
     *,
     check: bool,  # make it explicit so we always know if the code is handling errors
-    env: dict[str, str] | None = None,  # replaces the current environment
-    extra_env: dict[str, str] | None = None,  # appends to the current environment
+    extra_env: dict[str, str] | None = None,
     allow_tty: bool = True,
     remote: Remote | None = None,
     sudo: bool = False,
     **kwargs: Unpack[RunKwargs],
 ) -> subprocess.CompletedProcess[str]:
     "Wrapper around `subprocess.run` that supports extra functionality."
+    if remote and allow_tty:
+        # SSH's TTY will redirect all output to stdout, that may cause
+        # unwanted effects when used
+        assert not kwargs.get(
+            "capture_output"
+        ), "SSH's TTY is incompatible with capture_output"
+        assert not kwargs.get("stderr"), "SSH's TTY is incompatible with stderr"
+        assert not kwargs.get("stdout"), "SSH's TTY is incompatible with stdout"
+    env = None
     if remote:
-        assert env is None, "'env' can't be used with 'remote'"
         if extra_env:
             extra_env_args = [f"{env}={value}" for env, value in extra_env.items()]
             args = ["env", *extra_env_args, *args]
         if sudo:
             args = ["sudo", *args]
-        if allow_tty:
-            # SSH's TTY will redirect all output to stdout, that may cause
-            # unwanted effects when used
-            assert not kwargs.get(
-                "capture_output"
-            ), "SSH's TTY is incompatible with capture_output"
-            assert not kwargs.get("stderr"), "SSH's TTY is incompatible with stderr"
-            assert not kwargs.get("stdout"), "SSH's TTY is incompatible with stdout"
         if allow_tty and remote.tty:
             args = ["ssh", "-t", *remote.opts, remote.host, "--", *args]
         else:
             args = ["ssh", *remote.opts, remote.host, "--", *args]
     else:
         if extra_env:
-            env = (env or os.environ) | extra_env
+            env = os.environ | extra_env
         if sudo:
             args = ["sudo", *args]
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index fc9b5d8e634c..ebbc0a288606 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -51,19 +51,6 @@ def test_run(mock_run: Any) -> None:
         env=None,
     )
 
-    p.run_wrapper(
-        ["test", "--with", "flags"],
-        check=False,
-        env={"FOO": "bar"},
-    )
-    mock_run.assert_called_with(
-        ["test", "--with", "flags"],
-        check=False,
-        env={"FOO": "bar"},
-        text=True,
-        errors="surrogateescape",
-    )
-
     p.run_wrapper(
         ["test", "--with", "flags"],
         check=True,
@@ -96,6 +83,7 @@ def test_run(mock_run: Any) -> None:
         p.run_wrapper(
             ["test", "--with", "flags"],
             check=False,
-            env={"foo": "bar"},
+            allow_tty=True,
             remote=m.Remote("user@localhost", [], False),
+            capture_output=True,
         )
