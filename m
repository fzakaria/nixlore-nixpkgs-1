From: "aspauldingcode" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-compositor: fix XDG_RUNTIME_DIR not set on darwin
Date: Tue, 13 May 2025 16:54:08 +0000
Message-ID: <406794.patch.c0111c53c43f@nixpkgs.nixlore.dev>
In-Reply-To: <406794@nixpkgs.nixlore.dev>
References: <406794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406794/commits/c0111c53c43fe913d96cec494b7a9addb878cd30
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl-compositor/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owl-compositor/package.nix b/pkgs/by-name/ow/owl-compositor/package.nix
index 95e664b19889..a9c7c65b211e 100644
--- a/pkgs/by-name/ow/owl-compositor/package.nix
+++ b/pkgs/by-name/ow/owl-compositor/package.nix
@@ -75,7 +75,15 @@ stdenv.mkDerivation {
 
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
