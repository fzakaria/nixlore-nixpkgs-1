From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] sbcl: run pre/postCheck hooks
Date: Thu, 19 Oct 2023 16:03:48 +0000
Message-ID: <262107.patch.1c6e7b5937f6@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107/commits/1c6e7b5937f6bbbe0615f24870651ec6cda04ce4
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 3389ccd600cc..5fab77f5fb34 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -179,7 +179,11 @@ stdenv.mkDerivation (self: rec {
 
   # From the INSTALL docs
   checkPhase = ''
+    runHook preCheck
+
     (cd tests && sh run-tests.sh)
+
+    runHook postCheck
   '';
 
   installPhase = ''
