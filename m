From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamodb-local: Use JRE minimal
Date: Sat, 06 Jan 2024 23:15:00 +0000
Message-ID: <279251.patch.6ea802530245@nixpkgs.nixlore.dev>
In-Reply-To: <279251@nixpkgs.nixlore.dev>
References: <279251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279251/commits/6ea8025302457f204f76b620921b8a35866b6738
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamodb-local/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dynamodb-local/package.nix b/pkgs/by-name/dy/dynamodb-local/package.nix
index 5a422c7eef6f..b87a81969684 100644
--- a/pkgs/by-name/dy/dynamodb-local/package.nix
+++ b/pkgs/by-name/dy/dynamodb-local/package.nix
@@ -1,9 +1,21 @@
 { lib
 , stdenvNoCC
 , fetchurl
-, jre
+, jdk_headless
+, jre_minimal
 , makeBinaryWrapper
 }:
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.logging"
+      "java.xml"
+      "java.desktop"
+      "java.management"
+    ];
+    jdk = jdk_headless;
+  };
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dynamodb-local";
   version = "2023-12-14";
