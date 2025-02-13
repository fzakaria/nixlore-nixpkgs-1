From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: remove broken symlinks
Date: Thu, 13 Feb 2025 02:52:09 +0000
Message-ID: <381631.patch.79da88a08a15@nixpkgs.nixlore.dev>
In-Reply-To: <381631@nixpkgs.nixlore.dev>
References: <381631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381631/commits/79da88a08a15a7e3167a9dd872a6a394b44ab20a
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index a43d959baff1..e62bf9005deb 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -77,9 +77,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-x5qFCprn8q0xC88HudLV7W53X1Nkbz3F52RMp2PxIu8=";
   };
 
-  # There are broken symlinks in the node_modules
-  dontCheckForBrokenSymlinks = true;
-
   outputs = [
     "out"
     "cli"
@@ -171,6 +168,14 @@ stdenv.mkDerivation rec {
     mv ~/packages/typescript-utils/{dist,package.json} $out/packages/typescript-utils
     mv ~/{config,support,CREDITS.md,FAQ.md,LICENSE,README.md,package.json,yarn.lock} $out
 
+    # Remove broken symlinks in node_modules from workspace packages that aren't needed
+    # by the built artifact. If any new packages break the check for broken symlinks,
+    # they should be checked before adding them here to make sure they aren't likely to
+    # be needed, either now or in the future. If they might be, then we probably want
+    # to move the package to $out above instead of removing the broken symlink.
+    rm $out/node_modules/@peertube/{peertube-server,peertube-transcription-devtools,peertube-types-generator,tests}
+    rm $out/client/node_modules/@peertube/{peertube-transcription-devtools,peertube-types-generator,tests}
+
     mkdir -p $cli/bin
     mv ~/apps/peertube-cli/{dist,node_modules,package.json,yarn.lock} $cli
     ln -s $cli/dist/peertube.js $cli/bin/peertube-cli
