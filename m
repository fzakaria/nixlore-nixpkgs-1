From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fasthenry: fix build
Date: Wed, 21 May 2025 23:10:51 +0000
Message-ID: <409573.patch.9aaa4ac521a6@nixpkgs.nixlore.dev>
In-Reply-To: <409573@nixpkgs.nixlore.dev>
References: <409573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409573/commits/9aaa4ac521a67cc84b41b9c05e499e1c1ec40dd3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fasthenry/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fa/fasthenry/package.nix b/pkgs/by-name/fa/fasthenry/package.nix
index a48cc020e71a..b4595615ea6b 100644
--- a/pkgs/by-name/fa/fasthenry/package.nix
+++ b/pkgs/by-name/fa/fasthenry/package.nix
@@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=implicit-int"
+    "-Wno-error=return-mismatch"
+  ];
+
+
   preBuild =
     ''
       makeFlagsArray=(
