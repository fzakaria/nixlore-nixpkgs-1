From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dgoss: move to pkgs/by-name
Date: Sun, 24 Mar 2024 11:44:00 +0000
Message-ID: <298611.patch.381cfad636f9@nixpkgs.nixlore.dev>
In-Reply-To: <298611@nixpkgs.nixlore.dev>
References: <298611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298611/commits/381cfad636f9fcfe6fac41cbe702638df923abae
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dg/dgoss/package.nix | 49 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/dgoss/default.nix | 49 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/dg/dgoss/package.nix
 delete mode 100644 pkgs/tools/misc/dgoss/default.nix

diff --git a/pkgs/by-name/dg/dgoss/package.nix b/pkgs/by-name/dg/dgoss/package.nix
new file mode 100644
index 000000000000..cf396e70829e
--- /dev/null
+++ b/pkgs/by-name/dg/dgoss/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchFromGitHub
+, resholve
+, bash
+, coreutils
+, goss
+, which
+}:
+
+resholve.mkDerivation rec {
+  pname = "dgoss";
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "goss-org";
+    repo = "goss";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4LJD70Y6nxRWdcaPe074iP2MVUMDgoTOwWbC1JecVcI=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    sed -i '2i GOSS_PATH=${goss}/bin/goss' extras/dgoss/dgoss
+    install -D extras/dgoss/dgoss $out/bin/dgoss
+  '';
+
+  solutions = {
+    default = {
+      scripts = [ "bin/dgoss" ];
+      interpreter = "${bash}/bin/bash";
+      inputs = [ coreutils which ];
+      keep = {
+        "$CONTAINER_RUNTIME" = true;
+      };
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/goss-org/goss/blob/v${version}/extras/dgoss/README.md";
+    changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
+    description = "Convenience wrapper around goss that aims to bring the simplicity of goss to docker containers";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ hyzual anthonyroussel ];
+    mainProgram = "dgoss";
+  };
+}
diff --git a/pkgs/tools/misc/dgoss/default.nix b/pkgs/tools/misc/dgoss/default.nix
deleted file mode 100644
index cf396e70829e..000000000000
--- a/pkgs/tools/misc/dgoss/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, fetchFromGitHub
-, resholve
-, bash
-, coreutils
-, goss
-, which
-}:
-
-resholve.mkDerivation rec {
-  pname = "dgoss";
-  version = "0.4.6";
-
-  src = fetchFromGitHub {
-    owner = "goss-org";
-    repo = "goss";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-4LJD70Y6nxRWdcaPe074iP2MVUMDgoTOwWbC1JecVcI=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    sed -i '2i GOSS_PATH=${goss}/bin/goss' extras/dgoss/dgoss
-    install -D extras/dgoss/dgoss $out/bin/dgoss
-  '';
-
-  solutions = {
-    default = {
-      scripts = [ "bin/dgoss" ];
-      interpreter = "${bash}/bin/bash";
-      inputs = [ coreutils which ];
-      keep = {
-        "$CONTAINER_RUNTIME" = true;
-      };
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/goss-org/goss/blob/v${version}/extras/dgoss/README.md";
-    changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
-    description = "Convenience wrapper around goss that aims to bring the simplicity of goss to docker containers";
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ hyzual anthonyroussel ];
-    mainProgram = "dgoss";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b682c3501ecd..17593ac426f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5004,8 +5004,6 @@ with pkgs;
 
   ioport = callPackage ../os-specific/linux/ioport { };
 
-  dgoss = callPackage ../tools/misc/dgoss { };
-
   diagrams-builder = callPackage ../tools/graphics/diagrams-builder {
     inherit (haskellPackages) ghcWithPackages diagrams-builder;
   };
