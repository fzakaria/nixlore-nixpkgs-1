From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: Attempt to get IDE working, encountering new QT dylib errors
Date: Sun, 03 Nov 2024 09:58:45 +0000
Message-ID: <353325.patch.0441b6707372@nixpkgs.nixlore.dev>
In-Reply-To: <353325@nixpkgs.nixlore.dev>
References: <353325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353325/commits/0441b6707372286e54c52f6616c900f3fd73991b
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 25317723aacf..bb6e13ac5985 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -41,10 +41,6 @@ mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     "-DSYSTEM_BOOST=ON"
     "-DSYSTEM_YAMLCPP=ON"
-    # FIXME: Enabling darwin support but with the IDE disabled due to
-    # `macdeployqt` segfault in `installPhase`.
-    # Remove this when attempting to get the IDE building on darwin.
-    "-DSC_IDE=OFF"
   ];
 
   passthru = {
@@ -76,7 +72,6 @@ mkDerivation rec {
   };
 
   # The darwin target doesn't install headers by default.
-  # We copy them during `preConfigure` as configure phase appears to rm them.
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/include
     cp -r include $out/include/SuperCollider
@@ -95,16 +90,21 @@ mkDerivation rec {
     mkdir -p $out/lib/SuperCollider/plugins
     ln -s $out/Applications/SuperCollider.app/Contents/Resources/plugins/* $out/lib/SuperCollider/plugins/
 
-    # Expose the `sclang` and `scsynth` bins from the `.app` on darwin.
+    # Expose the bins from the `.app`.
     mkdir -p $out/bin
     ln -s $out/Applications/SuperCollider.app/Contents/MacOS/sclang $out/bin/sclang
+    ln -s $out/Applications/SuperCollider.app/Contents/MacOS/SuperCollider $out/bin/SuperCollider
     ln -s $out/Applications/SuperCollider.app/Contents/Resources/scsynth $out/bin/scsynth
+
+    # Remove executable permissions from `.dylib` and `.scx` files to prevent them from being wrapped.
+    find $out \( -name "*.dylib" -o -name "*.scx" \) -exec chmod a-x {} +
   '';
 
   meta = with lib; {
     description = "Programming language for real time audio synthesis";
     homepage = "https://supercollider.github.io";
     changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
+    mainProgram = "SuperCollider";
     maintainers = with maintainers; [ mitchmindtree ];
     license = licenses.gpl3Plus;
     platforms = with platforms; darwin ++ linux;
