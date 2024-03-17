From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aldente: 1.24.1 -> 1.27.3
Date: Sun, 17 Mar 2024 16:58:16 +0000
Message-ID: <296701.patch.629b012e04c9@nixpkgs.nixlore.dev>
In-Reply-To: <296701@nixpkgs.nixlore.dev>
References: <296701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296701/commits/629b012e04c93a5f653fc62060f2e0473ba74a0c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- also formatted with nixfmt-rfc-style
---
 pkgs/by-name/al/aldente/package.nix         | 49 +++++++++++++++++++++
 pkgs/os-specific/darwin/aldente/default.nix | 42 ------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 49 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/al/aldente/package.nix
 delete mode 100644 pkgs/os-specific/darwin/aldente/default.nix

diff --git a/pkgs/by-name/al/aldente/package.nix b/pkgs/by-name/al/aldente/package.nix
new file mode 100644
index 000000000000..9759dba06ebd
--- /dev/null
+++ b/pkgs/by-name/al/aldente/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "aldente";
+  version = "1.27.3";
+
+  src = fetchurl {
+    url = "https://github.com/davidwernhart/aldente-charge-limiter/releases/download/${finalAttrs.version}/AlDente.dmg";
+    hash = "sha256-G6Kpfy1LE1VG/nTks4KU6doTKZeJT6gk6JtKmUEy6FI=";
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  # AlDente.dmg is APFS formatted, unpack with 7zz
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = "AlDente.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/AlDente.app
+    cp -R . $out/Applications/AlDente.app
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "macOS tool to limit maximum charging percentage";
+    homepage = "https://apphousekitchen.com";
+    changelog = "https://github.com/davidwernhart/aldente-charge-limiter/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/os-specific/darwin/aldente/default.nix b/pkgs/os-specific/darwin/aldente/default.nix
deleted file mode 100644
index dd81cbece335..000000000000
--- a/pkgs/os-specific/darwin/aldente/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, _7zz
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "aldente";
-  version = "1.24.1";
-
-  src = fetchurl {
-    url = "https://github.com/davidwernhart/aldente-charge-limiter/releases/download/${finalAttrs.version}/AlDente.dmg";
-    hash = "sha256-vOv52SrUki2f9vGzYy8dhVJVxna2ZvhtG6WbKjCv3gA=";
-  };
-
-  dontBuild = true;
-  dontFixup = true;
-
-  # AlDente.dmg is APFS formatted, unpack with 7zz
-  nativeBuildInputs = [ _7zz ];
-
-  sourceRoot = "AlDente.app";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications/AlDente.app
-    cp -R . $out/Applications/AlDente.app
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "macOS tool to limit maximum charging percentage";
-    homepage = "https://apphousekitchen.com";
-    changelog = "https://github.com/davidwernhart/aldente-charge-limiter/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [ unfree ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ stepbrobd ];
-    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cb88ab12f6c..f0e14fa35126 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27239,8 +27239,6 @@ with pkgs;
 
   acpitool = callPackage ../os-specific/linux/acpitool { };
 
-  aldente = callPackage ../os-specific/darwin/aldente { };
-
   alfred = callPackage ../os-specific/linux/batman-adv/alfred.nix { };
 
   alertmanager-irc-relay = callPackage ../servers/monitoring/alertmanager-irc-relay { };
