From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Abnes-font: init 1.0.0 - Moved pkg to the right location for real this time
Date: Sat, 01 Mar 2025 22:25:33 +0000
Message-ID: <386241.patch.a600fa23f95c@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/a600fa23f95c0642e4bb7a9d41b8fef413139442
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abnes-font/default.nix | 37 ++++++++++++++++++++++++++
 pkgs/by-name/abnes-font/default.nix    | 37 --------------------------
 2 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ab/abnes-font/default.nix
 delete mode 100644 pkgs/by-name/abnes-font/default.nix

diff --git a/pkgs/by-name/ab/abnes-font/default.nix b/pkgs/by-name/ab/abnes-font/default.nix
new file mode 100644
index 000000000000..af027c083ad2
--- /dev/null
+++ b/pkgs/by-name/ab/abnes-font/default.nix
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
+    url = "https://befonts.com/wp-content/uploads/2020/10/abnes.zip";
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
+    description = "Font made by 177 Studio free for personal use.";
+    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      DrVoidest
+    ];
+  };
+}
diff --git a/pkgs/by-name/abnes-font/default.nix b/pkgs/by-name/abnes-font/default.nix
deleted file mode 100644
index af027c083ad2..000000000000
--- a/pkgs/by-name/abnes-font/default.nix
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
-    url = "https://befonts.com/wp-content/uploads/2020/10/abnes.zip";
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
-    description = "Font made by 177 Studio free for personal use.";
-    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      DrVoidest
-    ];
-  };
-}
