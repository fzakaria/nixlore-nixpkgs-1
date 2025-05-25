From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] fasthenry: fix build
Date: Sun, 25 May 2025 10:00:15 +0000
Message-ID: <410753.patch.cbe848490cf9@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/cbe848490cf9ab0cd9d348a7aa6fbebd9ffc456a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9aaa4ac521a67cc84b41b9c05e499e1c1ec40dd3)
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
