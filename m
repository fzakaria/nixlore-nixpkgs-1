From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] emilua: sparse checkout trial.protocol as only headers are used
Date: Thu, 05 Sep 2024 20:24:26 +0000
Message-ID: <339898.patch.72cd45cc354f@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/72cd45cc354fad3e1ca254b73d4b27815fdd1371
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../interpreters/emilua/default.nix           | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 4ef35441d344..fce2787224be 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -29,8 +29,22 @@ let
     owner = "breese";
     repo = "trial.protocol";
     rev = "79149f604a49b8dfec57857ca28aaf508069b669";
-    name = "trial-protocol";
-    hash = "sha256-Xd8bX3z9PZWU17N9R95HXdj6qo9at5FBL/+PTVaJgkw=";
+    sparseCheckout = [
+      "include"
+    ];
+    hash = "sha256-QpQ70KDcJyR67PtOowAF6w48GitMJ700B8HiEwDA5sU=";
+    postFetch = ''
+      rm $out/*.*
+      mkdir -p $out/lib/pkgconfig
+      cat > $out/lib/pkgconfig/trial-protocol.pc << EOF
+        Name: trial.protocol
+        Version: 0-unstable-2023-02-10
+        Description:  C++ header-only library with parsers and generators for network wire protocols
+        Requires:
+        Libs:
+        Cflags:
+      EOF
+    '';
   };
 in
 stdenv.mkDerivation rec {
@@ -55,6 +69,7 @@ stdenv.mkDerivation rec {
     liburing
     openssl
     cereal
+    trial-protocol-wrap
   ];
 
   nativeBuildInputs = [
@@ -80,12 +95,6 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    pushd subprojects
-    cp -r ${trial-protocol-wrap} trial-protocol
-    chmod +w trial-protocol
-    cp "packagefiles/trial.protocol/meson.build" "trial-protocol/"
-    popd
-
     patchShebangs src/emilua_gperf.awk --interpreter '${lib.getExe gawk} -f'
   '';
 
