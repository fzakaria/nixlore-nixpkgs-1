From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] mint-themes: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:50 +0000
Message-ID: <327144.patch.350a70036a1b@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/350a70036a1b91a9922b386aeacea6afe84f9347
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  4 +-
 pkgs/by-name/mi/mint-themes/package.nix       | 42 +++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |  2 +-
 .../desktops/cinnamon/mint-themes/default.nix | 42 -------------------
 4 files changed, 45 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/mi/mint-themes/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/mint-themes/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index b21ee008bf20..ae9d096721a1 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -66,9 +66,9 @@ in
         enable = mkDefault true;
 
         # Taken from mint-artwork.gschema.override
-        theme = mkIf (notExcluded pkgs.cinnamon.mint-themes) {
+        theme = mkIf (notExcluded pkgs.mint-themes) {
           name = mkDefault "Mint-Y-Aqua";
-          package = mkDefault pkgs.cinnamon.mint-themes;
+          package = mkDefault pkgs.mint-themes;
         };
         iconTheme = mkIf (notExcluded pkgs.mint-y-icons) {
           name = mkDefault "Mint-Y-Sand";
diff --git a/pkgs/by-name/mi/mint-themes/package.nix b/pkgs/by-name/mi/mint-themes/package.nix
new file mode 100644
index 000000000000..13db58183cb5
--- /dev/null
+++ b/pkgs/by-name/mi/mint-themes/package.nix
@@ -0,0 +1,42 @@
+{ fetchFromGitHub
+, lib
+, stdenvNoCC
+, python3
+, python3Packages
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "mint-themes";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-mkcIhZRaOUom1Rurz/IO646FSF50efLN6xfesPdyVHc=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    python3Packages.libsass
+  ];
+
+  preBuild = ''
+    patchShebangs .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    mv usr/share $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/mint-themes";
+    description = "Mint-X and Mint-Y themes for the cinnamon desktop";
+    license = licenses.gpl3; # from debian/copyright
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 81944bb86ce4..4b0ded586954 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -37,7 +37,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   nemo-fileroller = callPackage ./nemo-extensions/nemo-fileroller { };
   nemo-python = callPackage ./nemo-extensions/nemo-python { };
   nemo-with-extensions = callPackage ./nemo/wrapper.nix { };
-  mint-themes = callPackage ./mint-themes { };
   muffin = callPackage ./muffin { };
   xapp = callPackage ./xapp { };
 }) // lib.optionalAttrs config.allowAliases {
@@ -48,6 +47,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-cursor-themes = lib.warn "cinnamon.mint-cursor-themes was moved to top-level. Please use pkgs.mint-cursor-themes directly." pkgs.mint-cursor-themes; # Added on 2024-07-14
   mint-l-icons = lib.warn "cinnamon.mint-l-icons was moved to top-level. Please use pkgs.mint-l-icons directly." pkgs.mint-l-icons; # Added on 2024-07-14
   mint-l-theme = lib.warn "cinnamon.mint-l-theme was moved to top-level. Please use pkgs.mint-l-theme directly." pkgs.mint-l-theme; # Added on 2024-07-14
+  mint-themes = lib.warn "cinnamon.mint-themes was moved to top-level. Please use pkgs.mint-themes directly." pkgs.mint-themes; # Added on 2024-07-14
   mint-x-icons = lib.warn "cinnamon.mint-x-icons was moved to top-level. Please use pkgs.mint-x-icons directly." pkgs.mint-x-icons; # Added on 2024-07-14
   mint-y-icons = lib.warn "cinnamon.mint-y-icons was moved to top-level. Please use pkgs.mint-y-icons directly." pkgs.mint-y-icons; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
diff --git a/pkgs/desktops/cinnamon/mint-themes/default.nix b/pkgs/desktops/cinnamon/mint-themes/default.nix
deleted file mode 100644
index 13db58183cb5..000000000000
--- a/pkgs/desktops/cinnamon/mint-themes/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ fetchFromGitHub
-, lib
-, stdenvNoCC
-, python3
-, python3Packages
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "mint-themes";
-  version = "2.1.8";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-mkcIhZRaOUom1Rurz/IO646FSF50efLN6xfesPdyVHc=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    python3Packages.libsass
-  ];
-
-  preBuild = ''
-    patchShebangs .
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out
-    mv usr/share $out
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/mint-themes";
-    description = "Mint-X and Mint-Y themes for the cinnamon desktop";
-    license = licenses.gpl3; # from debian/copyright
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
