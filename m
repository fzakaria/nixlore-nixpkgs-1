From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expand-response-params: Fix windows build and add `mainProgram`
Date: Thu, 12 Sep 2024 05:00:48 +0000
Message-ID: <341299.patch.be13e1b4043e@nixpkgs.nixlore.dev>
In-Reply-To: <341299@nixpkgs.nixlore.dev>
References: <341299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341299/commits/be13e1b4043e79649cadfb58540fed3806c6506f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/expand-response-params/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/expand-response-params/default.nix b/pkgs/build-support/expand-response-params/default.nix
index 6868ab97d896..83972f6ed97a 100644
--- a/pkgs/build-support/expand-response-params/default.nix
+++ b/pkgs/build-support/expand-response-params/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   '';
   installPhase = ''
     mkdir -p $prefix/bin
-    mv expand-response-params $prefix/bin/
+    mv expand-response-params${stdenv.hostPlatform.extensions.executable} $prefix/bin/
   '';
 
   meta = {
@@ -38,5 +38,6 @@ stdenv.mkDerivation {
     '';
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    mainProgram = "expand-response-params${stdenv.hostPlatform.extensions.executable}";
   };
 }
