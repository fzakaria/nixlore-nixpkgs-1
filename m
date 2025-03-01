From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Abnes-font: init 1.0.0 - Moved package to correct location
Date: Sat, 01 Mar 2025 22:25:29 +0000
Message-ID: <386241.patch.1b124691f92f@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/1b124691f92f849eaf0db54e1d87b3f31f47393e
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/abnes-font/default.nix    | 37 ++++++++++++++++++++++++++
 pkgs/data/fonts/abnes-font/default.nix | 37 --------------------------
 2 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/abnes-font/default.nix
 delete mode 100644 pkgs/data/fonts/abnes-font/default.nix

diff --git a/pkgs/by-name/abnes-font/default.nix b/pkgs/by-name/abnes-font/default.nix
new file mode 100644
index 000000000000..956ed84f3714
--- /dev/null
+++ b/pkgs/by-name/abnes-font/default.nix
@@ -0,0 +1,37 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "abnes-font";
+  version = "1.0.0";
+
+  src = fetchzip {
+    url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";
+    hash = "sha256-x/AhooCW0+JF66kNaY96iB3+HpAd+l6QJ3bDZxf1xXk=";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src/*.ttf -t $out/share/fonts/truetype
+    install -Dm644 $src/*.otf -t $out/share/fonts/opentype
+
+    cp -p $src/Misc/License.txt $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Abnes Font made by 177 Studio free only for indivduals";
+    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      DrVoidest
+    ];
+  };
+}
diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
deleted file mode 100644
index 956ed84f3714..000000000000
--- a/pkgs/data/fonts/abnes-font/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenvNoCC,
-  fetchzip,
-  lib,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "abnes-font";
-  version = "1.0.0";
-
-  src = fetchzip {
-    url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";
-    hash = "sha256-x/AhooCW0+JF66kNaY96iB3+HpAd+l6QJ3bDZxf1xXk=";
-    stripRoot = false;
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 $src/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 $src/*.otf -t $out/share/fonts/opentype
-
-    cp -p $src/Misc/License.txt $out/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Abnes Font made by 177 Studio free only for indivduals";
-    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      DrVoidest
-    ];
-  };
-}
