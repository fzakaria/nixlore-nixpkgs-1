From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hobbits: enable on darwin
Date: Wed, 16 Apr 2025 22:10:58 +0000
Message-ID: <399324.patch.e3b97888888b@nixpkgs.nixlore.dev>
In-Reply-To: <399324@nixpkgs.nixlore.dev>
References: <399324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399324/commits/e3b97888888b1185b7b1bc2134293fbf6b9a7650
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hobbits/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/hobbits/package.nix b/pkgs/by-name/ho/hobbits/package.nix
index 40afc2fbbadc..2e5f1dbbd55d 100644
--- a/pkgs/by-name/ho/hobbits/package.nix
+++ b/pkgs/by-name/ho/hobbits/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-warn "pythonHome = \"/usr\"" "pythonHome = \"${python3}\""
     substituteInPlace cmake/gitversion.cmake \
       --replace-warn "[Mystery Build]" "${finalAttrs.version}"
+    substituteInPlace CMakeLists.txt \
+      --replace-warn "SELF_CONTAINED_APP OR APPLE" "SELF_CONTAINED_APP"
   '';
 
   buildInputs = [
@@ -46,11 +48,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv $out/hobbits.app $out/Applications
+    wrapProgram $out/Applications/hobbits.app/Contents/MacOS/hobbits \
+      --prefix DYLD_LIBRARY_PATH : $out/Applications/hobbits.app/Contents/Frameworks
+    ln -s $out/Applications/hobbits.app/Contents/MacOS/hobbits $out/bin/hobbits
+    # Prevent wrapping
+    find $out/Applications -type f -name "*.dylib" -exec chmod -x {} \;
+  '';
+
   meta = {
     description = "Multi-platform GUI for bit-based analysis, processing, and visualization";
     homepage = "https://github.com/Mahlet-Inc/hobbits";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 })
