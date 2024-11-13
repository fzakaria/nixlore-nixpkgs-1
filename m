From: "Vika" <vika@fireburn.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrokey-app2: add qtsvg
Date: Wed, 13 Nov 2024 15:31:09 +0000
Message-ID: <355686.patch.08ce95fa09a3@nixpkgs.nixlore.dev>
In-Reply-To: <355686@nixpkgs.nixlore.dev>
References: <355686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355686/commits/08ce95fa09a367a7f4ea6fa132b39e85f2acc4f9
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes icons not showing in the app.
---
 pkgs/tools/security/nitrokey-app2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
index deb74d7c8ce2..1175eef5ee83 100644
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -5,6 +5,7 @@
 , wrapQtAppsHook
 , qtbase
 , qtwayland
+, qtsvg
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -27,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [ qtbase ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
+    qtwayland qtsvg
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
