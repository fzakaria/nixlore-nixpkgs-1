From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-js: 3.21.2 -> 4.0.0
Date: Mon, 02 Jun 2025 06:07:48 +0000
Message-ID: <413144.patch.d77afc4c6493@nixpkgs.nixlore.dev>
In-Reply-To: <413144@nixpkgs.nixlore.dev>
References: <413144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413144/commits/d77afc4c6493c405ac65a813a2e3a14e46678238
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 26 +++++++++++------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index 2dc507f78eab..ef11c615823b 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -9,13 +9,13 @@
 
 buildBazelPackage rec {
   pname = "protoc-gen-js";
-  version = "3.21.4";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "protobuf-javascript";
     rev = "v${version}";
-    hash = "sha256-eIOtVRnHv2oz4xuVc4aL6JmhpvlODQjXHt1eJHsjnLg=";
+    hash = "sha256-E647zdLrQK6rfmopS2eerQPdPk/YM/4sr5K6GyA/2Zw=";
   };
 
   bazel = bazel_7;
@@ -31,29 +31,27 @@ buildBazelPackage rec {
 
   LIBTOOL = lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
 
-  fetchAttrs = {
-    preInstall = ''
-      rm -rv "$bazelOut/external/host_platform"
-    '';
-
-    hash = "sha256-CekpXINZSr6Hysa4qrVkdchBla9pgBwRtqBiuUGPNq0=";
-  };
+  fetchAttrs.hash = "sha256-3Sq6zSl38WRzy0ZkSj+/2q/UBZvlUQvyHd9RriYEW9w=";
 
   buildAttrs.installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install -Dm755 bazel-bin/generator/protoc-gen-js $out/bin/
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Protobuf plugin for generating JavaScript code";
     mainProgram = "protoc-gen-js";
     homepage = "https://github.com/protocolbuffers/protobuf-javascript";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = with licenses; [
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = with lib.licenses; [
       asl20
       bsd3
     ];
-    sourceProvenance = [ sourceTypes.fromSource ];
-    maintainers = [ ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = with lib.maintainers; [ adda ];
   };
 }
