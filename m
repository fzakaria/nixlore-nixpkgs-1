From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sigil: support darwin
Date: Sat, 05 Apr 2025 14:22:48 +0000
Message-ID: <396355.patch.7da8bc712fd9@nixpkgs.nixlore.dev>
In-Reply-To: <396355@nixpkgs.nixlore.dev>
References: <396355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396355/commits/7da8bc712fd90b556a6b08c63951b686a200d093
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/sigil/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
index d60ca6ecf8f5..4757585cf576 100644
--- a/pkgs/applications/editors/sigil/default.nix
+++ b/pkgs/applications/editors/sigil/default.nix
@@ -47,6 +47,20 @@ stdenv.mkDerivation rec {
     sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
   '';
 
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv bin/Sigil.app $out/Applications
+    # https://github.com/NixOS/nixpkgs/issues/186653
+    chmod -x $out/Applications/Sigil.app/Contents/lib/*.dylib \
+      $out/Applications/Sigil.app/Contents/polyfills/*.js \
+      $out/Applications/Sigil.app/Contents/python3lib/*.py \
+      $out/Applications/Sigil.app/Contents/hunspell_dictionaries/*.{aff,dic}
+
+    runHook postInstall
+  '';
+
   preFixup = ''
     qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
   '';
@@ -56,7 +70,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Sigil-Ebook/Sigil/";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ prince213 ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "sigil";
   };
 }
