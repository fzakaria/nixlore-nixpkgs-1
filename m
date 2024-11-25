From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] nixos-rebuild-ng: add TTY allocation in SSH
Date: Mon, 25 Nov 2024 20:09:49 +0000
Message-ID: <359097.patch.a6b9aaba1b11@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/a6b9aaba1b11ea22522113dc5058be6dc3615571
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/models.py       | 5 +++--
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py      | 6 +++++-
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py | 8 +++++---
 .../by-name/ni/nixos-rebuild-ng/src/tests/test_process.py | 7 ++++---
 4 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index d88faffaf019..5ee8d411ab0c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -119,11 +119,12 @@ class Profile:
 class SSH:
     host: str
     opts: list[str]
+    tty: bool
 
     @classmethod
-    def from_arg(cls, host: str | None) -> Self | None:
+    def from_arg(cls, host: str | None, tty: bool | None) -> Self | None:
         if host:
             opts = os.getenv("SSH_OPTS", "").split()
-            return cls(host, opts)
+            return cls(host, opts, bool(tty))
         else:
             return None
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 8ae25b5e767a..ef08673393a7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -10,6 +10,7 @@ from .models import SSH
 # Not exhaustive, but we can always extend it later.
 class RunKwargs(TypedDict, total=False):
     capture_output: bool
+    input: str | None
     stderr: int | None
     stdin: int | None
     stdout: int | None
@@ -33,7 +34,10 @@ def run_wrapper(
             args = ["env", *extra_env_args, *args]
         if sudo:
             args = ["sudo", *args]
-        args = ["ssh", *remote.opts, remote.host, "--", *args]
+        if remote.tty:
+            args = ["ssh", "-t", *remote.opts, remote.host, "--", *args]
+        else:
+            args = ["ssh", *remote.opts, remote.host, "--", *args]
     else:
         if extra_env:
             env = (env or os.environ) | extra_env
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 2095607f0b03..63cddc479f43 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -101,9 +101,11 @@ def test_profile_from_name(mock_mkdir: Any) -> None:
 
 
 def test_ssh_from_name(monkeypatch: Any) -> None:
-    assert m.SSH.from_arg("user@localhost") == m.SSH("user@localhost", [])
+    assert m.SSH.from_arg("user@localhost", None) == m.SSH("user@localhost", [], False)
 
     monkeypatch.setenv("SSH_OPTS", "-f foo -b bar")
-    assert m.SSH.from_arg("user@localhost") == m.SSH(
-        "user@localhost", ["-f", "foo", "-b", "bar"]
+    assert m.SSH.from_arg("user@localhost", True) == m.SSH(
+        "user@localhost",
+        ["-f", "foo", "-b", "bar"],
+        True,
     )
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index e0d516480711..19a56581b6fd 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -41,7 +41,7 @@ def test_run(mock_run: Any) -> None:
     p.run_wrapper(
         ["test", "--with", "flags"],
         check=True,
-        remote=m.SSH("user@localhost", ["--ssh", "opt"]),
+        remote=m.SSH("user@localhost", ["--ssh", "opt"], False),
     )
     mock_run.assert_called_with(
         ["ssh", "--ssh", "opt", "user@localhost", "--", "test", "--with", "flags"],
@@ -69,11 +69,12 @@ def test_run(mock_run: Any) -> None:
         check=True,
         sudo=True,
         extra_env={"FOO": "bar"},
-        remote=m.SSH("user@localhost", ["--ssh", "opt"]),
+        remote=m.SSH("user@localhost", ["--ssh", "opt"], True),
     )
     mock_run.assert_called_with(
         [
             "ssh",
+            "-t",
             "--ssh",
             "opt",
             "user@localhost",
@@ -96,5 +97,5 @@ def test_run(mock_run: Any) -> None:
             ["test", "--with", "flags"],
             check=False,
             env={"foo": "bar"},
-            remote=m.SSH("user@localhost", []),
+            remote=m.SSH("user@localhost", [], False),
         )
