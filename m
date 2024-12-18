From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sportstracker: check for correct JDK
Date: Wed, 18 Dec 2024 17:08:54 +0000
Message-ID: <366232.patch.f8ad4ecbbba3@nixpkgs.nixlore.dev>
In-Reply-To: <366232@nixpkgs.nixlore.dev>
References: <366232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366232/commits/f8ad4ecbbba3d3eb987b7a450420a6fe4746682a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sportstracker/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/sportstracker/package.nix b/pkgs/by-name/sp/sportstracker/package.nix
index 01136c8d3245..5fd76f47c3c5 100644
--- a/pkgs/by-name/sp/sportstracker/package.nix
+++ b/pkgs/by-name/sp/sportstracker/package.nix
@@ -11,10 +11,14 @@
 }:
 
 let
-  jdkWithJFX = jdk21.override {
-    enableJavaFX = true;
-    openjfx21 = openjfx21.override { withWebKit = true; };
-  };
+  jdkWithJFX =
+    if jdk21.pname == "openjdk" then
+      jdk21.override {
+        enableJavaFX = true;
+        openjfx21 = openjfx21.override { withWebKit = true; };
+      }
+    else
+      throw "bad jdk variant";
 in
 maven.buildMavenPackage rec {
   pname = "sportstracker";
