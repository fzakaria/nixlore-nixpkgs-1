From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] git-my: patch shebang
Date: Thu, 04 Jul 2024 09:50:05 +0000
Message-ID: <324521.patch.e7999c7acccc@nixpkgs.nixlore.dev>
In-Reply-To: <324521@nixpkgs.nixlore.dev>
References: <324521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324521/commits/e7999c7acccc01476c45b8970e997509d285a348
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-my/package.nix | 33 +++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/git-my/package.nix b/pkgs/by-name/gi/git-my/package.nix
index 2683af402287..1fbaffa0a42d 100644
--- a/pkgs/by-name/gi/git-my/package.nix
+++ b/pkgs/by-name/gi/git-my/package.nix
@@ -1,30 +1,39 @@
-{ lib, stdenv, fetchFromGitHub }:
+{
+  bash,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "git-my";
   version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "davidosomething";
     repo = "git-my";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "0jji5zw25jygj7g4f6f3k0p0s9g37r8iad8pa0s67cxbq2v4sc0v";
   };
 
+  buildInputs = [ bash ];
+
   dontBuild = true;
 
   installPhase = ''
-    install -Dm755 -t "$out"/bin ./git-my
+    runHook preInstall
+
+    install -Dm 755 -t "$out/bin" -- git-my
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    description =
-      "List remote branches if they're merged and/or available locally";
+  meta = {
+    description = "List remote branches if they're merged and/or available locally";
     homepage = "https://github.com/davidosomething/git-my";
-    license = licenses.free;
-    maintainers = with maintainers; [ bb010g ];
-    platforms = platforms.all;
+    license = lib.licenses.free;
+    maintainers = [ lib.maintainers.bb010g ];
+    platforms = lib.platforms.all;
     mainProgram = "git-my";
   };
-}
-
+})
