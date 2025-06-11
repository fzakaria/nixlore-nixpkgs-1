From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reckon: Add passthru.tests.version
Date: Wed, 11 Jun 2025 11:30:38 +0000
Message-ID: <415829.patch.15d2bf6cf6d8@nixpkgs.nixlore.dev>
In-Reply-To: <415829@nixpkgs.nixlore.dev>
References: <415829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415829/commits/15d2bf6cf6d88482f70bf3e021d4fabb37ccbf36
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/reckon/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/reckon/default.nix b/pkgs/tools/text/reckon/default.nix
index 7efdfe91cf64..a1dc52c8fe8a 100644
--- a/pkgs/tools/text/reckon/default.nix
+++ b/pkgs/tools/text/reckon/default.nix
@@ -5,6 +5,8 @@
   bundlerUpdateScript,
   makeWrapper,
   file,
+  testers,
+  reckon,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +33,13 @@ stdenv.mkDerivation rec {
       runHook postInstall
     '';
 
-  passthru.updateScript = bundlerUpdateScript "reckon";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = reckon;
+      version = "${version}";
+    };
+    updateScript = bundlerUpdateScript "reckon";
+  };
 
   meta = with lib; {
     description = "Flexibly import bank account CSV files into Ledger for command line accounting";
