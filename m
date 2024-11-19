From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jffi: migrate to ant setup hook
Date: Tue, 19 Nov 2024 05:55:30 +0000
Message-ID: <357162.patch.3e8d14fac4dc@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162/commits/3e8d14fac4dc4ea63145a5c4cd8582e2c8ddd777
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jffi/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/jf/jffi/package.nix b/pkgs/by-name/jf/jffi/package.nix
index 8d8cb04e69cf..c0926c4f5c52 100644
--- a/pkgs/by-name/jf/jffi/package.nix
+++ b/pkgs/by-name/jf/jffi/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     ant
+    ant.hook
     jdk
     pkg-config
     texinfo
@@ -34,22 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
   # The pkg-config script in the build.xml doesn't work propery
   # set the lib path manually to work around this.
   env.LIBFFI_LIBS = "${libffi}/lib/libffi${stdenv.hostPlatform.extensions.sharedLibrary}";
-  env.ANT_ARGS = "-Duse.system.libffi=1";
 
-  buildPhase = ''
-    runHook preBuild
-    ant jar
-    ant archive-platform-jar
-    runHook postBuild
-  '';
+  antFlags = [ "-Duse.system.libffi=1" ];
+
+  antBuildFlags = [
+    "jar"
+    "archive-platform-jar"
+  ];
 
   doCheck = true;
 
-  checkPhase = ''
-    runHook preCheck
-    ant test
-    runHook postCheck
-  '';
+  antCheckFlags = [ "test" ];
 
   installPhase = ''
     runHook preInstall
