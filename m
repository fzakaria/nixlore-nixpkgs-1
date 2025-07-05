From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flawz: don't use emulator for manpages and shell completions
Date: Sat, 05 Jul 2025 13:51:18 +0000
Message-ID: <422712.patch.1270d950ff93@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712/commits/1270d950ff9384dcecd4dcc5f880e12ed4706b47
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/fl/flawz/package.nix | 52 ++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
index 3e7ffcc60516..d37e6a1f6ab4 100644
--- a/pkgs/by-name/fl/flawz/package.nix
+++ b/pkgs/by-name/fl/flawz/package.nix
@@ -38,31 +38,39 @@ rustPlatform.buildRustPackage rec {
     "man"
   ];
 
-  postInstall =
-    let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-      flawz-mangen = "${emulator} $out/bin/flawz-mangen";
-      flawz-completions = "${emulator} $out/bin/flawz-completions";
-    in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-      export OUT_DIR=$(mktemp -d)
+  postInstall = ''
+    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      # bash
+      ''
+        export OUT_DIR=$(mktemp -d)
 
-      # Generate the man pages
-      ${flawz-mangen}
-      installManPage $OUT_DIR/flawz.1
+        # Generate the man pages
+        $out/bin/flawz-mangen
+        installManPage $OUT_DIR/flawz.1
 
-      # Generate shell completions
-      ${flawz-completions}
-      installShellCompletion \
-        --bash $OUT_DIR/flawz.bash \
-        --fish $OUT_DIR/flawz.fish \
-        --zsh $OUT_DIR/_flawz
+        # Generate shell completions
+        $out/bin/flawz-completions
+        installShellCompletion \
+          --bash $OUT_DIR/flawz.bash \
+          --fish $OUT_DIR/flawz.fish \
+          --zsh $OUT_DIR/_flawz
 
-      # Clean up temporary directory
-      rm -rf $OUT_DIR
-      # No need for these binaries to end up in the output
-      rm $out/bin/flawz-{completions,mangen}
-    '';
+        # Clean up temporary directory
+        rm -rf $OUT_DIR
+      ''
+    }
+    ${lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      # bash
+      ''
+        # copy man pages and shell completions from buildPackage
+        mkdir -p $out/share $man/share/man
+        cp -rp ${buildPackages.flawz}/share $out
+        cp -rp ${buildPackages.flawz.man}/share $man
+      ''
+    }
+    # No need for these binaries to end up in the output
+    rm $out/bin/flawz-{completions,mangen}
+  '';
 
   meta = {
     description = "Terminal UI for browsing CVEs";
