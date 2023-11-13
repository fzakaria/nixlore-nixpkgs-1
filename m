From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doge: migrate to by-name hierarchy
Date: Mon, 13 Nov 2023 16:32:20 +0000
Message-ID: <267244.patch.15dbc4869732@nixpkgs.nixlore.dev>
In-Reply-To: <267244@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244/commits/15dbc4869732913458ec945c9c3e774dace80752
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doge/package.nix | 19 +++++++++++++++++++
 pkgs/misc/doge/default.nix       | 19 -------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 19 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/do/doge/package.nix
 delete mode 100644 pkgs/misc/doge/default.nix

diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
new file mode 100644
index 000000000000..3fbf5992ade7
--- /dev/null
+++ b/pkgs/by-name/do/doge/package.nix
@@ -0,0 +1,19 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "doge";
+  version = "3.5.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0lwdl06lbpnaqqjk8ap9dsags3bzma30z17v0zc7spng1gz8m6xj";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/thiderman/doge";
+    description = "wow very terminal doge";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Gonzih ];
+    mainProgram = "doge";
+  };
+}
diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
deleted file mode 100644
index 3fbf5992ade7..000000000000
--- a/pkgs/misc/doge/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, python3Packages, fetchPypi }:
-
-python3Packages.buildPythonPackage rec {
-  pname = "doge";
-  version = "3.5.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0lwdl06lbpnaqqjk8ap9dsags3bzma30z17v0zc7spng1gz8m6xj";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/thiderman/doge";
-    description = "wow very terminal doge";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Gonzih ];
-    mainProgram = "doge";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e49b795ab57..29c6fd7aa39a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29229,8 +29229,6 @@ with pkgs;
 
   documize-community = callPackage ../servers/documize-community { };
 
-  doge = callPackage ../misc/doge { };
-
   doulos-sil = callPackage ../data/fonts/doulos-sil { };
 
   cabin = callPackage ../data/fonts/cabin { };
