From: "bodby" <baraa.homsi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] shantell-sans: moved to pkgs/by-name
Date: Wed, 13 Nov 2024 08:55:37 +0000
Message-ID: <355623.patch.01202b0aab15@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/01202b0aab157ec71fd94eeb30305e82307e862e
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shantell-sans/package.nix | 32 +++++++++++++++++++++++
 pkgs/data/fonts/shantell-sans/default.nix | 32 -----------------------
 2 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/sh/shantell-sans/package.nix
 delete mode 100644 pkgs/data/fonts/shantell-sans/default.nix

diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
new file mode 100644
index 000000000000..6db14db04394
--- /dev/null
+++ b/pkgs/by-name/sh/shantell-sans/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "shantell-sans";
+  version = "1.011";
+
+  src = fetchzip {
+    url = "https://github.com/arrowtype/shantell-sans/releases/download/${finalAttrs.version}/Shantell_Sans_${finalAttrs.version}.zip";
+    hash = "sha256-xgE4BSl2A7yeVP5hWWUViBDoU8pZ8KkJJrsSfGRIjOk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
+
+    install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
+    mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://shantellsans.com/";
+    description = "Marker-style font built for creative expression, typographic play, and animation";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ bodby ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
deleted file mode 100644
index 4e7dedafd062..000000000000
--- a/pkgs/data/fonts/shantell-sans/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchzip,
-  stdenvNoCC,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "shantell-sans";
-  version = "1.011";
-
-  src = fetchzip {
-    url = "https://github.com/arrowtype/shantell-sans/releases/download/${finalAttrs.version}/Shantell_Sans_${finalAttrs.version}.zip";
-    hash = "sha256-xgE4BSl2A7yeVP5hWWUViBDoU8pZ8KkJJrsSfGRIjOk=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t $out/share/fonts/opentype/ $(find $src -type f -name '*.otf')
-
-    install -D -t $out/share/fonts/truetype/ "$(find $src -type f -name '*.ttf')"
-    mv $out/share/fonts/truetype/"ShantellSans[BNCE,INFM,SPAC,ital,wght].ttf" $out/share/fonts/truetype/Shantell_Sans_Variable.ttf
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://shantellsans.com/";
-    description = "Marker-style font built for creative expression, typographic play, and animation";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ bodby ];
-    platforms = lib.platforms.all;
-  };
-}
