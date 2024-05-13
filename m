From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Chore fontconfig: add `expat` to `propagatedBuildInputs`
Date: Mon, 13 May 2024 01:48:51 +0000
Message-ID: <311222.patch.4499efeca44c@nixpkgs.nixlore.dev>
In-Reply-To: <311222@nixpkgs.nixlore.dev>
References: <311222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311222/commits/4499efeca44c5e7c2accd533c9d3952dd72d6dd3
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 669c2dec851c..33b5394d8803 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -32,11 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    expat
-  ] ++ lib.optional stdenv.isDarwin CoreFoundation;
+  buildInputs = lib.optional stdenv.isDarwin CoreFoundation;
 
   propagatedBuildInputs = [
+    expat
     freetype
   ];
 
