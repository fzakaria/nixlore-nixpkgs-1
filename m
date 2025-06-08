From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] banana-cursors: 1.0.0 -> 2.0.0 (renamed from banana-cursor)
Date: Sun, 08 Jun 2025 16:38:25 +0000
Message-ID: <415064.patch.adde6ebe1ebb@nixpkgs.nixlore.dev>
In-Reply-To: <415064@nixpkgs.nixlore.dev>
References: <415064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415064/commits/adde6ebe1ebbe9c3b42a195679fa1040716c1296
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-cursor/package.nix  | 41 -----------
 pkgs/by-name/ba/banana-cursors/package.nix | 80 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |  1 +
 3 files changed, 81 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/ba/banana-cursor/package.nix
 create mode 100644 pkgs/by-name/ba/banana-cursors/package.nix

diff --git a/pkgs/by-name/ba/banana-cursor/package.nix b/pkgs/by-name/ba/banana-cursor/package.nix
deleted file mode 100644
index aabdbdef7dc1..000000000000
--- a/pkgs/by-name/ba/banana-cursor/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  clickgen,
-  fetchFromGitHub,
-  lib,
-  stdenvNoCC,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "banana-cursor";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "ful1e5";
-    repo = "banana-cursor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-PI7381xf/GctQTnfcE0W3M3z2kqbX4VexMf17C61hT8=";
-  };
-
-  nativeBuildInputs = [
-    clickgen
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    ctgen build.toml --platforms x11 --bitmaps-dir bitmaps/Banana --out-dir $out/share/icons
-
-    runHook postBuild
-  '';
-
-  meta = {
-    description = "Banana Cursor";
-    homepage = "https://github.com/ful1e5/banana-cursor";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      getpsyched
-      yrd
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ba/banana-cursors/package.nix b/pkgs/by-name/ba/banana-cursors/package.nix
new file mode 100644
index 000000000000..cbdf50319abe
--- /dev/null
+++ b/pkgs/by-name/ba/banana-cursors/package.nix
@@ -0,0 +1,80 @@
+{
+  clickgen,
+  fetchFromGitHub,
+  fetchzip,
+  lib,
+  stdenvNoCC,
+}:
+
+let
+  colors = [
+    "blue"
+    "green"
+    "red"
+    "yellow"
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "banana-cursors";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ful1e5";
+    repo = "banana-cursor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DSgc3y4T/mWO9KC6KBy5W7M8TMM0s4U4pnr/Zy3yTMM=";
+  };
+
+  bitmaps = fetchzip {
+    url = "https://github.com/ful1e5/banana-cursor/releases/download/v${finalAttrs.version}/bitmaps.zip";
+    hash = "sha256-EOs5gzd2K75EKvMPHnxpjDPQpbckb/RkosrZB6JxDlk=";
+  };
+
+  nativeBuildInputs = [
+    clickgen
+  ];
+
+  outputs = [ "out" ] ++ colors;
+
+  buildPhase = ''
+    runHook preBuild
+
+    for dir in "$bitmaps"/*/; do
+      local theme_name=$(basename "$dir")
+      ctgen configs/x.build.toml --platforms x11 --bitmaps-dir "$dir" --theme-name "$theme_name"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    for output in $(getAllOutputNames); do
+      if [ "$output" == "out" ]; then
+        ln -s "$yellow" "$out"
+        continue
+      fi
+
+      local outputDir="''${!output}"
+      local iconsDir="$outputDir"/share/icons
+      mkdir -p "$iconsDir"
+
+      if [ "$output" == "yellow" ]; then
+        mv "themes/Banana" "$iconsDir"
+      else
+        mv "themes/Banana-''${output^}" "$iconsDir"
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Banana Cursors";
+    homepage = "https://github.com/ful1e5/banana-cursor";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ getpsyched ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d773e8004b81..e3c29e2fd6da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -326,6 +326,7 @@ mapAliases {
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
+  banana-cursor = lib.warnOnInstantiate "banana-cursor has been renamed to banana-cursors with new variants" banana-cursors; # Added 2025-11-21
   bandwidth = throw "'bandwidth' has been removed due to lack of maintenance"; # Added 2025-09-01
   banking = saldo; # added 2025-08-29
   barrier = throw "'barrier' has been removed as it is unmaintained. Consider 'deskflow' or 'input-leap' instead."; # Added 2025-09-29
