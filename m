From: "ilaumjd" <ilaumjd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftlint: add linux support, 0.56.1 -> 0.56.2
Date: Thu, 29 Aug 2024 02:21:52 +0000
Message-ID: <338080.patch.a88dc205be58@nixpkgs.nixlore.dev>
In-Reply-To: <338080@nixpkgs.nixlore.dev>
References: <338080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338080/commits/a88dc205be58e166fb8cb3bed16ee509a907f5e4
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index defd4f4ffc3c..9e706a78663b 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -7,12 +7,20 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "swiftlint";
-  version = "0.56.1";
+  version = "0.56.2";
 
-  src = fetchurl {
-    url = "https://github.com/realm/SwiftLint/releases/download/${version}/portable_swiftlint.zip";
-    hash = "sha256-EEOEKwZsLOdSdf24uj1oN6uyY4Ox+HIkClXIJ1d+wpk=";
-  };
+  src = fetchurl (
+    if stdenvNoCC.isDarwin then
+      {
+        url = "https://github.com/realm/SwiftLint/releases/download/${version}/portable_swiftlint.zip";
+        hash = "sha256-vfwALzKDBN/tyhZWZs7Llf23yqt7R27FsPtV33884MI=";
+      }
+    else
+      {
+        url = "https://github.com/realm/SwiftLint/releases/download/${version}/swiftlint_linux.zip";
+        hash = "sha256-KN9NqH4OC8nbLC53VXMNAnjsTXRKnld28q0RPCAfG2M=";
+      }
+  );
 
   dontPatch = true;
   dontConfigure = true;
@@ -36,7 +44,7 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.mit;
     mainProgram = "swiftlint";
     maintainers = with maintainers; [ matteopacini ];
-    platforms = platforms.darwin;
+    platforms = platforms.all;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
