From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetty: fix updateScript
Date: Wed, 30 Apr 2025 19:54:49 +0000
Message-ID: <403143.patch.e2a49956b3b4@nixpkgs.nixlore.dev>
In-Reply-To: <403143@nixpkgs.nixlore.dev>
References: <403143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403143/commits/e2a49956b3b45706a0e627218a281f42930d3163
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/jetty/11.x.nix    |  4 --
 pkgs/servers/http/jetty/12.x.nix    |  4 --
 pkgs/servers/http/jetty/common.nix  | 49 ----------------------
 pkgs/servers/http/jetty/default.nix | 63 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  7 +++-
 5 files changed, 68 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/servers/http/jetty/11.x.nix
 delete mode 100644 pkgs/servers/http/jetty/12.x.nix
 delete mode 100644 pkgs/servers/http/jetty/common.nix
 create mode 100644 pkgs/servers/http/jetty/default.nix

diff --git a/pkgs/servers/http/jetty/11.x.nix b/pkgs/servers/http/jetty/11.x.nix
deleted file mode 100644
index 4dee8f85987f..000000000000
--- a/pkgs/servers/http/jetty/11.x.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "11.0.25";
-  hash = "sha256-KaceKN/iu0QCv9hVmoXYvN7TxK9DwhiCcbjEnqcKSzs=";
-}
diff --git a/pkgs/servers/http/jetty/12.x.nix b/pkgs/servers/http/jetty/12.x.nix
deleted file mode 100644
index d2447c3c162d..000000000000
--- a/pkgs/servers/http/jetty/12.x.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "12.0.19";
-  hash = "sha256-rURjebDGDVNILjrim8zBTp5SvIFkWKxpC+oi8b5FTj8=";
-}
diff --git a/pkgs/servers/http/jetty/common.nix b/pkgs/servers/http/jetty/common.nix
deleted file mode 100644
index bd643a1b90ad..000000000000
--- a/pkgs/servers/http/jetty/common.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ version, hash }:
-
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "jetty";
-
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
-    inherit hash;
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    mv etc lib modules start.jar $out
-  '';
-
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/jetty/jetty.project.git";
-    allowedVersions = "^${lib.versions.major version}\\.";
-    ignoredVersions = "(alpha|beta).*";
-    rev-prefix = "jetty-";
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/jetty/jetty.project/releases/tag/jetty-${version}";
-    description = "Web server and javax.servlet container";
-    homepage = "https://jetty.org/";
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = with licenses; [
-      asl20
-      epl10
-    ];
-    maintainers = with maintainers; [
-      emmanuelrosa
-      anthonyroussel
-    ];
-  };
-}
diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
new file mode 100644
index 000000000000..76ac890cba81
--- /dev/null
+++ b/pkgs/servers/http/jetty/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gitUpdater,
+}:
+
+let
+  common =
+    { version, hash }:
+    stdenvNoCC.mkDerivation rec {
+      pname = "jetty";
+
+      inherit version;
+
+      src = fetchurl {
+        url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
+        inherit hash;
+      };
+
+      dontBuild = true;
+
+      installPhase = ''
+        mkdir -p $out
+        mv etc lib modules start.jar $out
+      '';
+
+      passthru.updateScript = gitUpdater {
+        url = "https://github.com/jetty/jetty.project.git";
+        allowedVersions = "^${lib.versions.major version}\\.";
+        ignoredVersions = "(alpha|beta).*";
+        rev-prefix = "jetty-";
+      };
+
+      meta = with lib; {
+        changelog = "https://github.com/jetty/jetty.project/releases/tag/jetty-${version}";
+        description = "Web server and javax.servlet container";
+        homepage = "https://jetty.org/";
+        platforms = platforms.all;
+        sourceProvenance = with sourceTypes; [ binaryBytecode ];
+        license = with licenses; [
+          asl20
+          epl10
+        ];
+        maintainers = with maintainers; [
+          emmanuelrosa
+          anthonyroussel
+        ];
+      };
+    };
+
+in
+{
+  jetty_11 = common {
+    version = "11.0.25";
+    hash = "sha256-KaceKN/iu0QCv9hVmoXYvN7TxK9DwhiCcbjEnqcKSzs=";
+  };
+
+  jetty_12 = common {
+    version = "12.0.19";
+    hash = "sha256-rURjebDGDVNILjrim8zBTp5SvIFkWKxpC+oi8b5FTj8=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b76f5e434c84..98e2282b0913 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11890,9 +11890,12 @@ with pkgs;
 
   inspircdMinimal = inspircd.override { extraModules = [ ]; };
 
+  inherit (callPackages ../servers/http/jetty { })
+    jetty_11
+    jetty_12
+    ;
+
   jetty = jetty_12;
-  jetty_12 = callPackage ../servers/http/jetty/12.x.nix { };
-  jetty_11 = callPackage ../servers/http/jetty/11.x.nix { };
 
   kanidm_1_4 = callPackage ../by-name/ka/kanidm/1_4.nix { kanidm = kanidm_1_4; };
   kanidm_1_5 = callPackage ../by-name/ka/kanidm/1_5.nix { kanidm = kanidm_1_5; };
