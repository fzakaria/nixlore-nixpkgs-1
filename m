From: "definfo" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: remove compcert from args
Date: Mon, 09 Sep 2024 16:19:01 +0000
Message-ID: <340810.patch.948f79aed854@nixpkgs.nixlore.dev>
In-Reply-To: <340810@nixpkgs.nixlore.dev>
References: <340810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340810/commits/948f79aed8546ac6c5914175b84b217019cde3ee
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/CertiGraph/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/coq-modules/CertiGraph/default.nix b/pkgs/development/coq-modules/CertiGraph/default.nix
index 0d2a22193944..fbe0cf06e1fc 100644
--- a/pkgs/development/coq-modules/CertiGraph/default.nix
+++ b/pkgs/development/coq-modules/CertiGraph/default.nix
@@ -3,7 +3,6 @@
   mkCoqDerivation,
   stdenv,
   lib,
-  compcert,
   VST,
   version ? null,
 }:
@@ -14,16 +13,16 @@ mkCoqDerivation {
 
   inherit version;
   defaultVersion = with lib.versions;
-    lib.switch [ coq.coq-version compcert.version VST.version ] [
-      { cases = [ "8.19" "3.14" "2.14" ]; out = "live"; }
-      { cases = [ (range "8.14" "8.16") "3.14" (isGe "2.8") ]; out = "CPS-Coq8.16"; }
+    lib.switch [ coq.coq-version VST.version ] [
+      { cases = [ "8.19" "2.14" ]; out = "live"; }
+      { cases = [ (range "8.14" "8.16") (isGe "2.8") ]; out = "CPS-Coq8.16"; }
     ] null;
   release."live" = {
     rev = "a2db4cf823730a104ddbde7f170627a47fc2f1b7";
     sha256 = "sha256-Bg1f8RHwXhaX0Fu1hM++MMGwfUE27pRZEKX2Zs6UPvI=";
   };
 
-  propagatedBuildInputs = [ compcert VST ];
+  propagatedBuildInputs = [ VST ];
 
   makeFlags = lib.optional stdenv.is32bit [ "BITSIZE=32" ];
 
