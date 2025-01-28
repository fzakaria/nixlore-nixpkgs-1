From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_open-english-wordnet:_2022_=E2=86=92_2024?=
Date: Tue, 28 Jan 2025 15:47:21 +0000
Message-ID: <377579.patch.e37947402f00@nixpkgs.nixlore.dev>
In-Reply-To: <377579@nixpkgs.nixlore.dev>
References: <377579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377579/commits/e37947402f003cc8473b863af6ac55d8ea401e18
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/open-english-wordnet/package.nix       | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/op/open-english-wordnet/package.nix b/pkgs/by-name/op/open-english-wordnet/package.nix
index 47522d7b7829..bf97ad5d7ef7 100644
--- a/pkgs/by-name/op/open-english-wordnet/package.nix
+++ b/pkgs/by-name/op/open-english-wordnet/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gzip,
   python3,
   stdenvNoCC,
@@ -9,31 +8,15 @@
 
 stdenvNoCC.mkDerivation (self: {
   pname = "open-english-wordnet";
-  version = "2022";
+  version = "2024";
 
   src = fetchFromGitHub {
     owner = "globalwordnet";
     repo = "english-wordnet";
     rev = "${self.version}-edition";
-    hash = "sha256-a1fWIp39uuJZL1aFX/r+ttLB1+kwh/XPHwphgENTQ5M=";
+    hash = "sha256-9HGcVoI4xnkIkGw03oF6jT0a5xqv4pZz1s0l0gvqsyY=";
   };
 
-  patches =
-    lib.mapAttrsToList
-      (
-        rev: hash:
-        fetchpatch {
-          url = "https://github.com/globalwordnet/english-wordnet/commit/${rev}.patch";
-          inherit hash;
-        }
-      )
-      {
-        # Upstream commit bumping the version number, accidentally ommited from the tagged release
-        "bc07902f8995b62c70f01a282b23f40f30630540" = "sha256-1e4MG/k86g3OFUhiShCCbNXnvDKrYFr1KlGVsGl++KI=";
-        # PR #982, “merge.py: Make result independent of filesystem order”
-        "6da46a48dd76a48ad9ff563e6c807b8271fc83cd" = "sha256-QkkJH7NVGy/IbeSWkotU80IGF4esz0b8mIL9soHdQtQ=";
-      };
-
   # TODO(nicoo): make compression optional?
   nativeBuildInputs = [
     gzip
@@ -45,8 +28,7 @@ stdenvNoCC.mkDerivation (self: {
     runHook preBuild
 
     echo Generating wn.xml
-    python scripts/from-yaml.py
-    python scripts/merge.py
+    python scripts/from_yaml.py
 
     echo Compressing
     gzip --best --no-name --stdout ./wn.xml > 'oewn:${self.version}.xml.gz'
@@ -54,6 +36,13 @@ stdenvNoCC.mkDerivation (self: {
     runHook postBuild
   '';
 
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    python scripts/validate.py
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
     install -Dt $out/share/wordnet 'oewn:${self.version}.xml.gz'
