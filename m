From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moneydance: only load openjfx on linux
Date: Wed, 15 May 2024 01:27:29 +0000
Message-ID: <311806.patch.1aa088ccfa51@nixpkgs.nixlore.dev>
In-Reply-To: <311806@nixpkgs.nixlore.dev>
References: <311806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311806/commits/1aa088ccfa515ca0480d68e0a7508e21eda19602
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin systems use prebuilt binary (Zulu) which has JavaFx included.
No need to include `inherit openjfx` as this is already done by https://github.com/NixOS/nixpkgs/blob/311cd0a3d88abaafdd5b5218efd6affea48fba7e/pkgs/top-level/java-packages.nix#L231
---
 pkgs/by-name/mo/moneydance/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index 0c86365380f4..17a521ca227f 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -1,9 +1,7 @@
 { lib, stdenv, fetchzip, makeWrapper, openjdk22, openjfx22, jvmFlags ? [ ] }:
 let
-  openjfx = openjfx22;
   jdk = openjdk22.override {
     enableJavaFX = true;
-    inherit openjfx;
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk openjfx ];
+  buildInputs = [ jdk ] ++ lib.optional (stdenv.isLinux) openjfx22;
 
   # Note the double escaping in the call to makeWrapper. The escapeShellArgs
   # call quotes each element of the flags list as a word[1] and returns a
