From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] promexplorer: build with lockfile
Date: Mon, 20 Nov 2023 10:30:20 +0000
Message-ID: <268685.patch.9069ba50a1ab@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/9069ba50a1abf8924ea4d02a269b44c5545c43b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promexplorer/lock.json   | 16 ++++++++++++++++
 pkgs/by-name/pr/promexplorer/package.nix | 22 ++++++++++++++++++++++
 pkgs/tools/misc/promexplorer/default.nix | 23 -----------------------
 pkgs/top-level/all-packages.nix          |  2 --
 4 files changed, 38 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/pr/promexplorer/lock.json
 create mode 100644 pkgs/by-name/pr/promexplorer/package.nix
 delete mode 100644 pkgs/tools/misc/promexplorer/default.nix

diff --git a/pkgs/by-name/pr/promexplorer/lock.json b/pkgs/by-name/pr/promexplorer/lock.json
new file mode 100644
index 000000000000..b4df2eff89fd
--- /dev/null
+++ b/pkgs/by-name/pr/promexplorer/lock.json
@@ -0,0 +1,16 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "illwill"
+      ],
+      "path": "/nix/store/3lmm3z36qn4gz7bfa209zv0pqrpm3di9-source",
+      "ref": "v0.3.2",
+      "rev": "1d12cb36ab7b76c31d2d25fa421013ecb382e625",
+      "sha256": "0f9yncl5gbdja18mrqf5ixrdgrh95k0khda923dm1jd1x1b7ar8z",
+      "srcDir": "",
+      "url": "https://github.com/johnnovak/illwill/archive/1d12cb36ab7b76c31d2d25fa421013ecb382e625.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/pr/promexplorer/package.nix b/pkgs/by-name/pr/promexplorer/package.nix
new file mode 100644
index 000000000000..d0443ecf1aa6
--- /dev/null
+++ b/pkgs/by-name/pr/promexplorer/package.nix
@@ -0,0 +1,22 @@
+{ lib, buildNimPackage, fetchFromGitHub }:
+buildNimPackage (finalAttrs: {
+  pname = "promexplorer";
+  version = "0.0.5";
+  src = fetchFromGitHub {
+    owner = "marcusramberg";
+    repo = "promexplorer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-a+9afqdgLgGf2hOWf/QsElq+CurDfE1qDmYCzodZIDU=";
+  };
+
+  lockFile = ./lock.json;
+
+  meta = with lib; {
+    description = "A simple tool to explore prometheus exporter metrics";
+    homepage = "https://github.com/marcusramberg/promexplorer";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ marcusramberg ];
+    mainProgram = "promexplorer";
+  };
+})
diff --git a/pkgs/tools/misc/promexplorer/default.nix b/pkgs/tools/misc/promexplorer/default.nix
deleted file mode 100644
index 3f02597bbcff..000000000000
--- a/pkgs/tools/misc/promexplorer/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, nimPackages, fetchFromGitHub }:
-nimPackages.buildNimPackage rec {
-  pname = "promexplorer";
-  version = "0.0.5";
-  nimBinOnly = true;
-  src = fetchFromGitHub {
-    owner = "marcusramberg";
-    repo = "promexplorer";
-    rev = "v${version}";
-    hash = "sha256-a+9afqdgLgGf2hOWf/QsElq+CurDfE1qDmYCzodZIDU=";
-  };
-
-  buildInputs = with nimPackages; [ illwill illwillwidgets ];
-
-  meta = with lib; {
-    description = "A simple tool to explore prometheus exporter metrics";
-    homepage = "https://github.com/marcusramberg/promexplorer";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ marcusramberg ];
-    mainProgram = "promexplorer";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70f805e425d6..90c18edfb19e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11332,8 +11332,6 @@ with pkgs;
 
   present-cli = callPackage ../tools/misc/present-cli { };
 
-  promexplorer = callPackage ../tools/misc/promexplorer { };
-
   pulsemixer = callPackage ../tools/audio/pulsemixer { };
 
   pwsafe = callPackage ../applications/misc/pwsafe { };
