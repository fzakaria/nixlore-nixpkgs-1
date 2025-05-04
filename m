From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.checkpoint-schedules: init at 1.0.4
Date: Sun, 04 May 2025 03:35:52 +0000
Message-ID: <404041.patch.fb44ac974da4@nixpkgs.nixlore.dev>
In-Reply-To: <404041@nixpkgs.nixlore.dev>
References: <404041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404041/commits/fb44ac974da44a5b94c7334934cf2d457a490561
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../checkpoint-schedules/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/checkpoint-schedules/default.nix

diff --git a/pkgs/development/python-modules/checkpoint-schedules/default.nix b/pkgs/development/python-modules/checkpoint-schedules/default.nix
new file mode 100644
index 000000000000..d7d30130eb93
--- /dev/null
+++ b/pkgs/development/python-modules/checkpoint-schedules/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "checkpoint-schedules";
+  version = "1.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "firedrakeproject";
+    repo = "checkpoint_schedules";
+    tag = "v${version}";
+    hash = "sha256-3bn/KxxtRLRtOHFeULQdnndonpuhuYLL8/y/zoAurzY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "checkpoint_schedules"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://www.firedrakeproject.org/checkpoint_schedules";
+    downloadPage = "https://github.com/firedrakeproject/checkpoint_schedules";
+    description = "Schedules for incremental checkpointing of adjoint simulations";
+    changelog = "https://github.com/firedrakeproject/checkpoint_schedules/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1613dfd9e0b5..cfcb472d58d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2402,6 +2402,8 @@ self: super: with self; {
 
   checkdmarc = callPackage ../development/python-modules/checkdmarc { };
 
+  checkpoint-schedules = callPackage ../development/python-modules/checkpoint-schedules { };
+
   checksumdir = callPackage ../development/python-modules/checksumdir { };
 
   cheetah3 = callPackage ../development/python-modules/cheetah3 { };
