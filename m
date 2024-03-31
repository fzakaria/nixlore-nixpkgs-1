From: "Henning Kiel" <henning.kiel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetryPlugins.poeblix: renamed from poetryPlugins.poetry-plugin-poeblix
Date: Sun, 31 Mar 2024 07:30:32 +0000
Message-ID: <300432.patch.c9b3b7ed1a48@nixpkgs.nixlore.dev>
In-Reply-To: <300432@nixpkgs.nixlore.dev>
References: <300432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300432/commits/c9b3b7ed1a48ae24800453f14b84271003e380fa
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/poetry/default.nix     |  2 +-
 .../poetry/plugins/poeblix.nix                | 40 +++++++++++++++++++
 .../poetry/plugins/poetry-plugin-poeblix.nix  | 37 -----------------
 3 files changed, 41 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/tools/package-management/poetry/plugins/poeblix.nix
 delete mode 100644 pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix

diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 415a2c0274d3..01745041f96b 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -27,10 +27,10 @@ let
   });
 
   plugins = ps: with ps; {
+    poeblix = callPackage ./plugins/poeblix.nix { };
     poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
     poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
     poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
-    poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };
   };
 
   # selector is a function mapping pythonPackages to a list of plugins
diff --git a/pkgs/tools/package-management/poetry/plugins/poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
new file mode 100644
index 000000000000..6b1c2db227ab
--- /dev/null
+++ b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, poetry
+}:
+
+buildPythonPackage rec {
+  pname = "poeblix";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spoorn";
+    repo = "poeblix";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  buildInputs = [
+    poetry
+  ];
+
+  pythonImportsCheck = ["poeblix"];
+
+  # poeblix tests currently fail with Python 3.11: https://github.com/spoorn/poeblix/issues/22
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/spoorn/poeblix/releases/tag/${src.rev}";
+    description = "Poetry plugin for building wheel files with locked dependencies and validating wheel/docker containers";
+    license = licenses.mit;
+    homepage = "https://github.com/spoorn/poeblix";
+    maintainers = with maintainers; [ hennk ];
+  };
+}
diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
deleted file mode 100644
index 6e8cad3ef953..000000000000
--- a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, poetry-core
-}:
-
-buildPythonPackage rec {
-  pname = "poetry-plugin-poeblix";
-  version = "0.10.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "spoorn";
-    repo = "poeblix";
-    rev = "refs/tags/${version}";
-    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
-  };
-
-  postPatch = ''
-    sed -i '/poetry =/d' pyproject.toml
-  '';
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  doCheck = false;
-  pythonImportsCheck = ["poeblix"];
-
-  meta = with lib; {
-    changelog = "https://github.com/spoorn/poeblix/releases/tag/${src.rev}";
-    description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
-    license = licenses.mit;
-    homepage = "https://github.com/spoorn/poeblix";
-    maintainers = with maintainers; [ hennk ];
-  };
-}
