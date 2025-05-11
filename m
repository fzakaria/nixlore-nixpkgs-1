From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtg-tools: fix path for hap.py and add tests.
Date: Sun, 11 May 2025 22:00:57 +0000
Message-ID: <406276.patch.023b50d066a5@nixpkgs.nixlore.dev>
In-Reply-To: <406276@nixpkgs.nixlore.dev>
References: <406276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406276/commits/023b50d066a52601138da93737edb4cfe02211cb
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hap.py can call vfceval for rtg-tools but some executables cannot
be found.
---
 pkgs/by-name/rt/rtg-tools/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
index 3fe57e0e80ae..d61c7f288415 100644
--- a/pkgs/by-name/rt/rtg-tools/package.nix
+++ b/pkgs/by-name/rt/rtg-tools/package.nix
@@ -5,6 +5,9 @@
   jdk,
   ant,
   git,
+  coreutils,
+  hostname,
+  gawk,
   unzip,
 }:
 
@@ -44,11 +47,19 @@ stdenv.mkDerivation rec {
     # Use a location outside nix (must be writable)
     substituteInPlace installer/rtg \
       --replace-fail  '$THIS_DIR/rtg.cfg' '$HOME/.config/rtg-tools/rtg.cfg'  \
-      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/openjdk/bin/java"'
+      --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${jdk}/lib/opendk/bin/java"' \
+      --replace-fail uname ${lib.getExe' coreutils "uname"} \
+      --replace-fail awk ${lib.getExe gawk} \
+      --replace-fail "hostname -s" "${lib.getExe hostname} -s"
+
 
     sed -i '/USER_JAVA_OPTS=$RTG_JAVA_OPTS/a mkdir -p $HOME/.config/rtg-tools'  installer/rtg
   '';
 
+  checkPhase = ''
+    ant runalltests
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/RealTimeGenomics/rtg-tools";
     description = "Useful utilities for dealing with VCF files and sequence data, especially vcfeval";
