From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] metabase: migrate to by-name
Date: Wed, 12 Mar 2025 18:45:01 +0000
Message-ID: <389311.patch.9d035c1db1f6@nixpkgs.nixlore.dev>
In-Reply-To: <389311@nixpkgs.nixlore.dev>
References: <389311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389311/commits/9d035c1db1f66b5ec1ee0a361f4dfc10ee1df206
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 45 ++++++++++++++++++++++++++++
 pkgs/servers/metabase/default.nix    | 45 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 45 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/me/metabase/package.nix
 delete mode 100644 pkgs/servers/metabase/default.nix

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
new file mode 100644
index 000000000000..d6cac37c3e2d
--- /dev/null
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jdk11,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "metabase";
+  version = "0.52.8";
+
+  src = fetchurl {
+    url = "https://downloads.metabase.com/v${version}/metabase.jar";
+    hash = "sha256-Z14BuKaSAMzlgdtqppc/3ItCxVZwE4E1EQUVMVR6JwQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    makeWrapper ${jdk11}/bin/java $out/bin/metabase --add-flags "-jar $src"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Easy, open source way for everyone in your company to ask questions and learn from data";
+    homepage = "https://metabase.com";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.agpl3Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      schneefux
+      thoughtpolice
+      mmahut
+    ];
+    mainProgram = "metabase";
+  };
+  passthru.tests = {
+    inherit (nixosTests) metabase;
+  };
+}
diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
deleted file mode 100644
index d6cac37c3e2d..000000000000
--- a/pkgs/servers/metabase/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jdk11,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "metabase";
-  version = "0.52.8";
-
-  src = fetchurl {
-    url = "https://downloads.metabase.com/v${version}/metabase.jar";
-    hash = "sha256-Z14BuKaSAMzlgdtqppc/3ItCxVZwE4E1EQUVMVR6JwQ=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    makeWrapper ${jdk11}/bin/java $out/bin/metabase --add-flags "-jar $src"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Easy, open source way for everyone in your company to ask questions and learn from data";
-    homepage = "https://metabase.com";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.agpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      schneefux
-      thoughtpolice
-      mmahut
-    ];
-    mainProgram = "metabase";
-  };
-  passthru.tests = {
-    inherit (nixosTests) metabase;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01cee5c744ab..9af2936b224b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2618,10 +2618,6 @@ with pkgs;
           throw "mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed; however you are attempting to use it in a situation where ${stdenv.hostPlatform.config} can execute ${stdenv.targetPlatform.config}. Consider only adding mesonEmulatorHook according to a conditional based canExecute in your package expression."
       );
 
-  metabase = callPackage ../servers/metabase {
-    jdk11 = jdk11_headless;
-  };
-
   mkspiffs = callPackage ../tools/filesystems/mkspiffs { };
 
   mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
