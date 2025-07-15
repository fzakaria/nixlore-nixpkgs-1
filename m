From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gazelle-origin: migrate to by-name
Date: Tue, 15 Jul 2025 18:48:30 +0000
Message-ID: <425538.patch.e5c7114db14c@nixpkgs.nixlore.dev>
In-Reply-To: <425538@nixpkgs.nixlore.dev>
References: <425538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425538/commits/e5c7114db14c77ed89078e7471ac7e6fa6b5686f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gazelle-origin/package.nix | 39 ++++++++++++++++++++++
 pkgs/tools/misc/gazelle-origin/default.nix | 39 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ga/gazelle-origin/package.nix
 delete mode 100644 pkgs/tools/misc/gazelle-origin/default.nix

diff --git a/pkgs/by-name/ga/gazelle-origin/package.nix b/pkgs/by-name/ga/gazelle-origin/package.nix
new file mode 100644
index 000000000000..37ef0aedd9cc
--- /dev/null
+++ b/pkgs/by-name/ga/gazelle-origin/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  bencoder,
+  pyyaml,
+  requests,
+}:
+buildPythonApplication rec {
+  pname = "gazelle-origin";
+  version = "3.0.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    # Use the spinfast319 fork, since it seems that upstream
+    # at <https://github.com/x1ppy/gazelle-origin> is inactive
+    owner = "spinfast319";
+    rev = version;
+    hash = "sha256-+yMKnfG2f+A1/MxSBFLaHfpCgI2m968iXqt+2QanM/c=";
+  };
+
+  propagatedBuildInputs = [
+    bencoder
+    pyyaml
+    requests
+  ];
+
+  pythonImportsCheck = [ "gazelleorigin" ];
+
+  meta = with lib; {
+    description = "Tool for generating origin files using the API of Gazelle-based torrent trackers";
+    homepage = "https://github.com/spinfast319/gazelle-origin";
+    # TODO license is unspecified in the upstream, as well as the fork
+    license = licenses.unfree;
+    maintainers = with maintainers; [ somasis ];
+    mainProgram = "gazelle-origin";
+  };
+}
diff --git a/pkgs/tools/misc/gazelle-origin/default.nix b/pkgs/tools/misc/gazelle-origin/default.nix
deleted file mode 100644
index 37ef0aedd9cc..000000000000
--- a/pkgs/tools/misc/gazelle-origin/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  bencoder,
-  pyyaml,
-  requests,
-}:
-buildPythonApplication rec {
-  pname = "gazelle-origin";
-  version = "3.0.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    repo = pname;
-    # Use the spinfast319 fork, since it seems that upstream
-    # at <https://github.com/x1ppy/gazelle-origin> is inactive
-    owner = "spinfast319";
-    rev = version;
-    hash = "sha256-+yMKnfG2f+A1/MxSBFLaHfpCgI2m968iXqt+2QanM/c=";
-  };
-
-  propagatedBuildInputs = [
-    bencoder
-    pyyaml
-    requests
-  ];
-
-  pythonImportsCheck = [ "gazelleorigin" ];
-
-  meta = with lib; {
-    description = "Tool for generating origin files using the API of Gazelle-based torrent trackers";
-    homepage = "https://github.com/spinfast319/gazelle-origin";
-    # TODO license is unspecified in the upstream, as well as the fork
-    license = licenses.unfree;
-    maintainers = with maintainers; [ somasis ];
-    mainProgram = "gazelle-origin";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17d3cb80f782..de1e77cc8941 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12133,8 +12133,6 @@ with pkgs;
 
   gauche = callPackage ../development/interpreters/gauche { };
 
-  gazelle-origin = python3Packages.callPackage ../tools/misc/gazelle-origin { };
-
   geany = callPackage ../applications/editors/geany { };
   geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { };
 
