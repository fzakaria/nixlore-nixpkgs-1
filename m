From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] j: get rid of nested with
Date: Mon, 29 Jan 2024 03:32:05 +0000
Message-ID: <284672.patch.6f8fe2f65186@nixpkgs.nixlore.dev>
In-Reply-To: <284672@nixpkgs.nixlore.dev>
References: <284672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284672/commits/6f8fe2f65186dc97d717e4ee20685763eef55050
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/j/j/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
index a9e05bb105b9..b0f171f424b4 100644
--- a/pkgs/by-name/j/j/package.nix
+++ b/pkgs/by-name/j/j/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://jsoftware.com/";
     description = "J programming language, an ASCII-based APL successor";
     longDescription = ''
@@ -78,10 +78,9 @@ stdenv.mkDerivation rec {
       of data. It is a powerful tool for developing algorithms and exploring
       problems that are not already well understood.
     '';
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ raskin synthetica AndersonTorres ];
-    broken = stdenv.isDarwin;
-    platforms = platforms.all;
+    license = with lib.licenses; [ gpl3Only ];
     mainProgram = "jconsole";
+    maintainers = with lib.maintainers; [ raskin synthetica AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
 }
