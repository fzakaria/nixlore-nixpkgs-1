From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-generator: move to by-name
Date: Sun, 01 Sep 2024 10:52:48 +0000
Message-ID: <338777.patch.eacef538b2ca@nixpkgs.nixlore.dev>
In-Reply-To: <338777@nixpkgs.nixlore.dev>
References: <338777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338777/commits/eacef538b2ca2b75dc97d645fe253a4b76b15449
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/license-generator/package.nix | 21 +++++++++++++++++++
 pkgs/tools/misc/license-generator/default.nix | 21 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 21 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/li/license-generator/package.nix
 delete mode 100644 pkgs/tools/misc/license-generator/default.nix

diff --git a/pkgs/by-name/li/license-generator/package.nix b/pkgs/by-name/li/license-generator/package.nix
new file mode 100644
index 000000000000..311e163c963e
--- /dev/null
+++ b/pkgs/by-name/li/license-generator/package.nix
@@ -0,0 +1,21 @@
+{ lib, fetchCrate, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "license-generator";
+  version = "1.2.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-RofgO5pJJlHP1rHFK5pgvi1TF77ZYrLYP5EML43zQMI=";
+  };
+
+  cargoHash = "sha256-6iJJ6ZK5ZUfKG+1qYehz1LeYs6kzS1QlTjIogCLWjZA=";
+
+  meta = with lib; {
+    description = "Command-line tool for generating license files";
+    homepage = "https://github.com/azu/license-generator";
+    license = licenses.mit;
+    maintainers = with maintainers; [ loicreynier ];
+    mainProgram = "license-generator";
+  };
+}
diff --git a/pkgs/tools/misc/license-generator/default.nix b/pkgs/tools/misc/license-generator/default.nix
deleted file mode 100644
index 311e163c963e..000000000000
--- a/pkgs/tools/misc/license-generator/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, fetchCrate, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "license-generator";
-  version = "1.2.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-RofgO5pJJlHP1rHFK5pgvi1TF77ZYrLYP5EML43zQMI=";
-  };
-
-  cargoHash = "sha256-6iJJ6ZK5ZUfKG+1qYehz1LeYs6kzS1QlTjIogCLWjZA=";
-
-  meta = with lib; {
-    description = "Command-line tool for generating license files";
-    homepage = "https://github.com/azu/license-generator";
-    license = licenses.mit;
-    maintainers = with maintainers; [ loicreynier ];
-    mainProgram = "license-generator";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59126af72914..872cc8b04b35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1857,8 +1857,6 @@ with pkgs;
 
   license-cli = callPackage ../tools/misc/license-cli { };
 
-  license-generator = callPackage ../tools/misc/license-generator { };
-
   linux-router = callPackage ../tools/networking/linux-router { };
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
