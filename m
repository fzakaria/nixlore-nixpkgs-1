From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dq: 20241027 -> 20250201
Date: Mon, 27 Jan 2025 01:01:58 +0000
Message-ID: <377180.patch.25a83c9f8121@nixpkgs.nixlore.dev>
In-Reply-To: <377180@nixpkgs.nixlore.dev>
References: <377180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377180/commits/25a83c9f8121f001ac0ac3db166021310d112f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dq/dq/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dq/dq/package.nix b/pkgs/by-name/dq/dq/package.nix
index 196d9ecc609e..20f9673af874 100644
--- a/pkgs/by-name/dq/dq/package.nix
+++ b/pkgs/by-name/dq/dq/package.nix
@@ -5,15 +5,15 @@
   installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dq";
-  version = "20241027";
+  version = "20250201";
 
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "dq";
-    tag = version;
-    hash = "sha256-aXNj2JsSCxp3+zTF2/7SAffrzwQH+3NCppxpnPCLT4o=";
+    tag = finalAttrs.version;
+    hash = "sha256-SFX71SNLvBTxDC8xWOMAp2gYz+8K5fod2hSTzQAXpo8=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -27,12 +27,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Recursive DNS/DNSCurve server and comandline tool";
     homepage = "https://github.com/janmojzis/dq";
-    changelog = "https://github.com/janmojzis/dq/releases/tag/${version}";
-    license = licenses.cc0;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ sikmir ];
+    changelog = "https://github.com/janmojzis/dq/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sikmir ];
   };
-}
+})
