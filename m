From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] (filebot)(refactor)(native libmediainfo fix)
Date: Fri, 30 May 2025 17:12:28 +0000
Message-ID: <412423.patch.187836078407@nixpkgs.nixlore.dev>
In-Reply-To: <412423@nixpkgs.nixlore.dev>
References: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423/commits/187836078407cffe920147e119b7362818e0883b
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index ec542be40f16..15d9f83e4185 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -1,4 +1,4 @@
-{
+{ system,
   lib,
   stdenv,
   fetchurl,
@@ -66,7 +66,27 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ openjdk17 ]}
     # Expose the binary in bin to make runnable.
     ln -s $out/opt/filebot.sh $out/bin/filebot
-  '';
+
+# Use nixpkgs default libmediainfo to avoid conflicts
+system="${system}"
+
+case $system in
+  x86_64-linux)
+    rm $out/opt/lib/Linux-x86_64/libmediainfo.so
+    ln -s ${lib.getLib libmediainfo}/lib/libmediainfo.so $out/opt/lib/Linux-x86_64/
+    ;;
+  aarch64-linux)
+    rm $out/opt/lib/Linux-aarch64/libmediainfo.so
+    ln -s ${lib.getLib libmediainfo}/lib/libmediainfo.so $out/opt/lib/Linux-aarch64/
+    ;;
+  *)
+# Keep default libs
+exit 1
+esac
+
+
+
+ '';
 
   passthru.updateScript = genericUpdater {
     versionLister = writeShellScript "filebot-versionLister" ''
