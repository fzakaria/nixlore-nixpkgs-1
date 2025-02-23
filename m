From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rappel: unstable-2019-09-09 -> 0-unstable-2024-03-07
Date: Sun, 23 Feb 2025 21:50:14 +0000
Message-ID: <384613.patch.b1d37acb9dad@nixpkgs.nixlore.dev>
In-Reply-To: <384613@nixpkgs.nixlore.dev>
References: <384613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384613/commits/b1d37acb9dad5a08e1e251d8e53503f54fd7e38f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rappel/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ra/rappel/package.nix b/pkgs/by-name/ra/rappel/package.nix
index e8f00c133b43..752de57d93ef 100644
--- a/pkgs/by-name/ra/rappel/package.nix
+++ b/pkgs/by-name/ra/rappel/package.nix
@@ -1,26 +1,27 @@
 {
+  lib,
+  stdenv,
   fetchFromGitHub,
   libedit,
   makeWrapper,
   nasm,
-  lib,
-  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rappel";
-  version = "unstable-2019-09-09";
+  version = "0-unstable-2024-03-07";
 
   src = fetchFromGitHub {
     owner = "yrp604";
     repo = "rappel";
-    rev = "31a06762d34880ff2ed7176ca71bd8a6b91b10d5";
-    sha256 = "0wj3hypqfrjra8mwmn32hs5qs6ic81cq3gn1v0b2fba6vkqcsqfy";
+    rev = "981d8faf32b984e791841193498f46313fb6a56d";
+    hash = "sha256-EnHNwasET3EdYjOQtvg4SDC9cWIA7RKP6xox3Ux9oRk=";
   };
 
-  buildInputs = [ libedit ];
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [ libedit ];
+
   installPhase = ''
     runHook preInstall
 
@@ -30,12 +31,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/yrp604/rappel";
     description = "Pretty janky assembly REPL";
     mainProgram = "rappel";
-    license = licenses.bsdOriginal;
-    maintainers = [ maintainers.pamplemousse ];
-    platforms = platforms.linux;
+    license = lib.licenses.bsdOriginal;
+    maintainers = [ lib.maintainers.pamplemousse ];
+    platforms = lib.platforms.linux;
   };
 }
