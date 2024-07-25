From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] shab: move to by-name
Date: Thu, 25 Jul 2024 20:39:44 +0000
Message-ID: <329997.patch.ebed8837b50e@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/ebed8837b50e7ecdf3d009ba1ed9063b713d9233
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shab/package.nix | 74 ++++++++++++++++++++++++++++++++
 pkgs/tools/text/shab/default.nix | 74 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/sh/shab/package.nix
 delete mode 100644 pkgs/tools/text/shab/default.nix

diff --git a/pkgs/by-name/sh/shab/package.nix b/pkgs/by-name/sh/shab/package.nix
new file mode 100644
index 000000000000..bbc60921903d
--- /dev/null
+++ b/pkgs/by-name/sh/shab/package.nix
@@ -0,0 +1,74 @@
+{ bash, stdenv, lib, runCommand, writeText, fetchFromGitHub }:
+let
+  version = "1.0.0";
+
+  shab = stdenv.mkDerivation {
+    pname = "shab";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "zimbatm";
+      repo = "shab";
+      rev = "v${version}";
+      sha256 = "02lf1s6plhhcfyj9xha44wij9jbphb1x5q55xj3b5bx2ji2jsvji";
+    };
+
+    postPatch = ''
+      for f in test.sh test/*.sh; do
+        patchShebangs "$f"
+      done
+    '';
+
+    doCheck = true;
+    doInstallCheck = true;
+
+    checkPhase = ''
+      ./test.sh
+    '';
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp ./shab $out/bin/shab
+    '';
+
+    installCheckPhase = ''
+      [[ "$(echo 'Hello $entity' | entity=world $out/bin/shab)" == 'Hello world' ]]
+    '';
+
+    passthru = {
+      inherit render renderText;
+    };
+
+    meta = with lib; {
+      description = "Bash templating language";
+      mainProgram = "shab";
+      homepage = "https://github.com/zimbatm/shab";
+      license = licenses.unlicense;
+      maintainers = with maintainers; [ zimbatm ];
+      platforms = bash.meta.platforms;
+    };
+  };
+
+  /*
+     shabScript:       a path or filename to use as a template
+     parameters.name:  the name to use as part of the store path
+     parameters:       variables to expose to the template
+   */
+  render = shabScript: parameters:
+    let extraParams = {
+          inherit shabScript;
+        };
+    in runCommand "out" (parameters // extraParams) ''
+      ${shab}/bin/shab "$shabScript" >$out
+    '';
+
+  /*
+     shabScriptText:   a string to use as a template
+     parameters.name:  the name to use as part of the store path
+     parameters:       variables to expose to the template
+   */
+  renderText = shabScriptText: parameters:
+    render (writeText "template" shabScriptText) parameters;
+
+in
+  shab
diff --git a/pkgs/tools/text/shab/default.nix b/pkgs/tools/text/shab/default.nix
deleted file mode 100644
index bbc60921903d..000000000000
--- a/pkgs/tools/text/shab/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ bash, stdenv, lib, runCommand, writeText, fetchFromGitHub }:
-let
-  version = "1.0.0";
-
-  shab = stdenv.mkDerivation {
-    pname = "shab";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "zimbatm";
-      repo = "shab";
-      rev = "v${version}";
-      sha256 = "02lf1s6plhhcfyj9xha44wij9jbphb1x5q55xj3b5bx2ji2jsvji";
-    };
-
-    postPatch = ''
-      for f in test.sh test/*.sh; do
-        patchShebangs "$f"
-      done
-    '';
-
-    doCheck = true;
-    doInstallCheck = true;
-
-    checkPhase = ''
-      ./test.sh
-    '';
-
-    installPhase = ''
-      mkdir -p $out/bin
-      cp ./shab $out/bin/shab
-    '';
-
-    installCheckPhase = ''
-      [[ "$(echo 'Hello $entity' | entity=world $out/bin/shab)" == 'Hello world' ]]
-    '';
-
-    passthru = {
-      inherit render renderText;
-    };
-
-    meta = with lib; {
-      description = "Bash templating language";
-      mainProgram = "shab";
-      homepage = "https://github.com/zimbatm/shab";
-      license = licenses.unlicense;
-      maintainers = with maintainers; [ zimbatm ];
-      platforms = bash.meta.platforms;
-    };
-  };
-
-  /*
-     shabScript:       a path or filename to use as a template
-     parameters.name:  the name to use as part of the store path
-     parameters:       variables to expose to the template
-   */
-  render = shabScript: parameters:
-    let extraParams = {
-          inherit shabScript;
-        };
-    in runCommand "out" (parameters // extraParams) ''
-      ${shab}/bin/shab "$shabScript" >$out
-    '';
-
-  /*
-     shabScriptText:   a string to use as a template
-     parameters.name:  the name to use as part of the store path
-     parameters:       variables to expose to the template
-   */
-  renderText = shabScriptText: parameters:
-    render (writeText "template" shabScriptText) parameters;
-
-in
-  shab
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d638859738fb..81840eb63c67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6086,8 +6086,6 @@ with pkgs;
 
   sgp4 = callPackage ../development/libraries/sgp4 { };
 
-  shab = callPackage ../tools/text/shab { };
-
   sheldon = callPackage ../tools/misc/sheldon {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
