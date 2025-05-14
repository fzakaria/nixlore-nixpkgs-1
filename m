From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] moarvm: avoid with lib;
Date: Wed, 14 May 2025 08:48:09 +0000
Message-ID: <406978.patch.8bf80c7a93c0@nixpkgs.nixlore.dev>
In-Reply-To: <406978@nixpkgs.nixlore.dev>
References: <406978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406978/commits/8bf80c7a93c0f37dfdc4779709f82655996ee13e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index 42b5b657442f..76b183182c5c 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -36,16 +36,16 @@ stdenv.mkDerivation rec {
 
   configureScript = "${perl}/bin/perl ./Configure.pl";
 
-  meta = with lib; {
+  meta = {
     description = "VM with adaptive optimization and JIT compilation, built for Rakudo";
     homepage = "https://moarvm.org";
-    license = licenses.artistic2;
-    maintainers = with maintainers; [
+    license = lib.licenses.artistic2;
+    maintainers = with lib.maintainers; [
       thoughtpolice
       sgo
       prince213
     ];
     mainProgram = "moar";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
