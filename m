From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librsvg: don't use emulator for shell completions
Date: Sat, 05 Jul 2025 13:51:19 +0000
Message-ID: <422712.patch.6b66e198f313@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712/commits/6b66e198f313105f61666096c2590749245a4bc9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/li/librsvg/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 9e156eaccbe6..a6b11a5b90d0 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -156,19 +156,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/rsvg-convert"
+        else
+          lib.getExe buildPackages.librsvg;
     in
-    lib.optionalString withPixbufLoader ''
+    ''
+      installShellCompletion --cmd rsvg-convert \
+        --bash <(${exe} --completion bash) \
+        --fish <(${exe} --completion fish) \
+        --zsh <(${exe} --completion zsh)
+    ''
+    + lib.optionalString withPixbufLoader ''
       # Merge gdkpixbuf and librsvg loaders
       GDK_PIXBUF=$out/${gdk-pixbuf.binaryDir}
       cat ${lib.getLib gdk-pixbuf}/${gdk-pixbuf.binaryDir}/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
       mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
-    ''
-    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-      installShellCompletion --cmd rsvg-convert \
-        --bash <(${emulator} $out/bin/rsvg-convert --completion bash) \
-        --fish <(${emulator} $out/bin/rsvg-convert --completion fish) \
-        --zsh <(${emulator} $out/bin/rsvg-convert --completion zsh)
     '';
 
   postFixup = lib.optionalString withIntrospection ''
