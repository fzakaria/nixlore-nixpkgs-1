From: "aspauldingcode" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] owl-compositor: fix XDG_RUNTIME_DIR not set on darwin
Date: Tue, 13 May 2025 16:34:31 +0000
Message-ID: <406792.patch.444138042361@nixpkgs.nixlore.dev>
In-Reply-To: <406792@nixpkgs.nixlore.dev>
References: <406792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406792/commits/444138042361e6c31ecf3e0456a023b12d49626b
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl-compositor/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owl-compositor/package.nix b/pkgs/by-name/ow/owl-compositor/package.nix
index 6a25f6a56879..a9c7c65b211e 100644
--- a/pkgs/by-name/ow/owl-compositor/package.nix
+++ b/pkgs/by-name/ow/owl-compositor/package.nix
@@ -54,9 +54,6 @@ stdenv.mkDerivation {
       libxkbcommon
       wayland
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Cocoa
-    ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       gnustep-back
     ];
@@ -78,7 +75,15 @@ stdenv.mkDerivation {
 
     mkdir -p $out/{Applications,bin}
     mv Owl.app $out/Applications
-    makeWrapper $out/{Applications/Owl.app${lib.optionalString stdenv.hostPlatform.isDarwin "/Contents/MacOS"},bin}/Owl
+
+    cat > $out/bin/Owl <<EOF
+    #!/bin/sh
+    export XDG_RUNTIME_DIR="/tmp/runtime-\$(id -un)"
+    mkdir -p "\$XDG_RUNTIME_DIR"
+    chmod 700 "\$XDG_RUNTIME_DIR"
+    exec "$out/Applications/Owl.app${lib.optionalString stdenv.hostPlatform.isDarwin "/Contents/MacOS"}/Owl" "\$@"
+    EOF
+    chmod +x $out/bin/Owl
 
     runHook postInstall
   '';
