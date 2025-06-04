From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopsy: fix java.lang.UnsatisfiedLinkError
Date: Wed, 04 Jun 2025 03:48:22 +0000
Message-ID: <413781.patch.4aec450a138e@nixpkgs.nixlore.dev>
In-Reply-To: <413781@nixpkgs.nixlore.dev>
References: <413781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413781/commits/4aec450a138e689d0eafa801cee81f88ad28e813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/338870

(cherry picked from commit b58041abb1aaf09cde92843107f0288a191d6290)
---
 pkgs/by-name/au/autopsy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autopsy/package.nix b/pkgs/by-name/au/autopsy/package.nix
index e9fc15a10076..1eec7007d043 100644
--- a/pkgs/by-name/au/autopsy/package.nix
+++ b/pkgs/by-name/au/autopsy/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     testdisk
     imagemagick
     jdkWithJfx
+    sleuthkit
   ];
 
   installPhase = ''
@@ -44,9 +45,11 @@ stdenv.mkDerivation rec {
     # Run the provided setup script to make files executable and copy sleuthkit
     TSK_JAVA_LIB_PATH="${sleuthkit}/share/java" bash $out/unix_setup.sh -j '${jdkWithJfx}' -n autopsy
 
+    # --add-flags "--nosplash" -> https://github.com/sleuthkit/autopsy/issues/6980
     substituteInPlace $out/bin/autopsy \
       --replace-warn 'APPNAME=`basename "$PRG"`' 'APPNAME=autopsy'
     wrapProgram $out/bin/autopsy \
+      --add-flags "--nosplash" \
       --run 'export SOLR_LOGS_DIR="$HOME/.autopsy/dev/var/log"' \
       --run 'export SOLR_PID_DIR="$HOME/.autopsy/dev"' \
       --prefix PATH : "${
