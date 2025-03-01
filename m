From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Abnes-font: init 1.0.0 - added myself to the maintaners list
Date: Sat, 01 Mar 2025 22:25:31 +0000
Message-ID: <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/5cceda2be9cff81e804176c269399dfc01a53ed4
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Abnes-font: init 1.0.0 - Moved package to correct location

Abnes-font: init 1.0.0 - Corrected upstream url and update description
---
 maintainers/maintainer-list.nix        |  6 +++++
 pkgs/by-name/abnes-font/default.nix    | 37 ++++++++++++++++++++++++++
 pkgs/data/fonts/abnes-font/default.nix | 37 --------------------------
 3 files changed, 43 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/abnes-font/default.nix
 delete mode 100644 pkgs/data/fonts/abnes-font/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f9aebf127ec..18108993cca8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6356,6 +6356,12 @@
     githubId = 252042;
     keys = [ { fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715"; } ];
   };
+  DrVoidest = {
+    name = "Dr. Void";
+    email = "Dr.Void_Industries@proton.me";
+    github = "DrVoidest";
+    githubId = 177856788;
+  };
   DrymarchonShaun = {
     name = "Shaun";
     email = "drymarchonshaun@protonmail.com";
diff --git a/pkgs/by-name/abnes-font/default.nix b/pkgs/by-name/abnes-font/default.nix
new file mode 100644
index 000000000000..af027c083ad2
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
