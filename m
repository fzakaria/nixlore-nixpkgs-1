From: "DamiDoug" <75175586+damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-linux_?= =?utf-8?q?support?=
Date: Fri, 27 Dec 2024 20:01:50 +0000
Message-ID: <368631.patch.58d41c40081a@nixpkgs.nixlore.dev>
In-Reply-To: <368631@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631/commits/58d41c40081a918db2f6dbef535fd9c69eb337cd
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 62 +++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 3a06aab24701..d181f0f06a0f 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -22,7 +22,7 @@
 
 let
   pname = "spotube";
-  version = "3.8.3";
+  version = "3.9.0";
 
   meta = {
     description = "Open source, cross-platform Spotify client compatible across multiple platforms";
@@ -40,24 +40,50 @@ let
       "x86_64-linux"
       "x86_64-darwin"
       "aarch64-darwin"
+      "aarch64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 
-  fetchArtifact =
-    { filename, hash }:
-    fetchurl {
-      url = "https://github.com/KRTirtho/spotube/releases/download/v${version}/${filename}";
-      inherit hash;
+  sources =
+    let
+      fetchArtifact =
+        { filename, hash }:
+        fetchurl {
+          url = "https://github.com/KRTirtho/spotube/releases/download/v${version}/${filename}";
+          inherit hash;
+        };
+    in
+    {
+      "aarch64-linux" = fetchArtifact {
+        filename = "Spotube-linux-aarch64.deb";
+        hash = "sha256-KBuUAgUU6c/rBkkbpYjSarzckIoi+gRtCkumvtaoras=";
+      };
+      "x86_64-linux" = fetchArtifact {
+        filename = "Spotube-linux-x86_64.deb";
+        hash = "sha256-vzzK3csyKYP6fKKIoysziBsc2tqrg5LXS/6KoXBtNVI=";
+      };
+      "x86_64-darwin" = fetchArtifact {
+        filename = "Spotube-macos-universal.dmg";
+        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
+      };
+      "aarch64-darwin" = fetchArtifact {
+        filename = "Spotube-macos-universal.dmg";
+        hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
+      };
     };
 
+  src = sources.${stdenv.hostPlatform.system};
+
   darwin = stdenv.mkDerivation {
-    inherit pname version meta;
+    inherit
+      pname
+      version
+      meta
+      src
+      ;
 
-    src = fetchArtifact {
-      filename = "Spotube-macos-universal.dmg";
-      hash = "sha256-N1H/Vy5QQi8zAqiqAi5aTnUQcKC/EgL3GUhEfnCkaAQ=";
-    };
+    passthru = { inherit sources; };
 
     sourceRoot = ".";
 
@@ -76,12 +102,14 @@ let
   };
 
   linux = stdenv.mkDerivation {
-    inherit pname version meta;
-
-    src = fetchArtifact {
-      filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-x75ie9FXunClMT+YZVFlvl2VSDl933QYMRpEYjJ8YhY=";
-    };
+    inherit
+      pname
+      version
+      meta
+      src
+      ;
+
+    passthru = { inherit sources; };
 
     nativeBuildInputs = [
       autoPatchelfHook
