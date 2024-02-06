From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextflow: Use latest openjdk
Date: Tue, 06 Feb 2024 08:41:45 +0000
Message-ID: <286701.patch.1a5de2d13f7c@nixpkgs.nixlore.dev>
In-Reply-To: <286701@nixpkgs.nixlore.dev>
References: <286701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286701/commits/1a5de2d13f7c4cf801a434355e8dd527b536f91f
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think there's some speed ups in 19.
---
 pkgs/development/interpreters/nextflow/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index 8c3a3cec4ed3..5c9fcfc5fbbb 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 , makeWrapper
-, openjdk17
+, openjdk
 , wget
 , which
 , gnused
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
-    openjdk17
+    openjdk
     wget
     which
     gnused
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     wrapProgram $out/bin/nextflow \
       --prefix PATH : ${lib.makeBinPath nativeBuildInputs} \
-      --set JAVA_HOME ${openjdk17.home}
+      --set JAVA_HOME ${openjdk.home}
   '';
 
   meta = with lib; {
