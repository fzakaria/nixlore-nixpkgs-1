From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python312Packages.nox: apply backport for wntrblm/nox#903
Date: Wed, 04 Dec 2024 21:20:43 +0000
Message-ID: <361878.patch.1d423154ab19@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/1d423154ab199b1b18003867bcdc5e7e8f43737c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nox/default.nix            |  5 +++
 .../fix-broken-mock-on-cpython-3.12.8.patch   | 35 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/nox/fix-broken-mock-on-cpython-3.12.8.patch

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 2751d971c175..9485022155da 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
     hash = "sha256-GdNz34A8IKwPG/270sY5t3SoggGCZMWfDq/Wyhk0ez8=";
   };
 
+  patches = [
+    # Backport of https://github.com/wntrblm/nox/pull/903, which can be removed on next release
+    ./fix-broken-mock-on-cpython-3.12.8.patch
+  ];
+
   build-system = [ hatchling ];
 
   dependencies =
diff --git a/pkgs/development/python-modules/nox/fix-broken-mock-on-cpython-3.12.8.patch b/pkgs/development/python-modules/nox/fix-broken-mock-on-cpython-3.12.8.patch
new file mode 100644
index 000000000000..f634c3534b93
--- /dev/null
+++ b/pkgs/development/python-modules/nox/fix-broken-mock-on-cpython-3.12.8.patch
@@ -0,0 +1,35 @@
+diff --git a/nox/command.py b/nox/command.py
+index 671875c..4984168 100644
+--- a/nox/command.py
++++ b/nox/command.py
+@@ -30,6 +30,8 @@ TYPE_CHECKING = False
+ if TYPE_CHECKING:
+     from typing import IO
+ 
++_PLATFORM = sys.platform
++
+ ExternalType = Literal["error", True, False]
+ 
+ 
+@@ -63,7 +65,7 @@ def _clean_env(env: Mapping[str, str | None] | None = None) -> dict[str, str] |
+     clean_env = {k: v for k, v in env.items() if v is not None}
+ 
+     # Ensure systemroot is passed down, otherwise Windows will explode.
+-    if sys.platform == "win32":
++    if _PLATFORM.startswith("win"):
+         clean_env.setdefault("SYSTEMROOT", os.environ.get("SYSTEMROOT", ""))
+ 
+     return clean_env
+diff --git a/tests/test_command.py b/tests/test_command.py
+index ae398e9..904cf34 100644
+--- a/tests/test_command.py
++++ b/tests/test_command.py
+@@ -157,7 +157,7 @@ def test_run_env_remove(monkeypatch):
+     )
+ 
+ 
+-@mock.patch("sys.platform", "win32")
++@mock.patch("nox.command._PLATFORM", "win32")
+ def test_run_env_systemroot():
+     systemroot = os.environ.setdefault("SYSTEMROOT", "sigil")
+ 
