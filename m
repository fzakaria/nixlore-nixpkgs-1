From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] sbcl: doCheck = true
Date: Thu, 19 Oct 2023 16:03:38 +0000
Message-ID: <262107.patch.094f6b98c7af@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107/commits/094f6b98c7afca9012a48cac3ceb71419308537b
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 2f18dcc78d4c..c74f213943ba 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -161,6 +161,13 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
+  doCheck = true;
+
+  # From the INSTALL docs
+  checkPhase = ''
+    (cd tests && sh run-tests.sh)
+  '';
+
   installPhase = ''
     runHook preInstall
 
