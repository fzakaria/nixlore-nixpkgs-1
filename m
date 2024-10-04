From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] guile-hall: migrate to by-name
Date: Fri, 04 Oct 2024 12:36:14 +0000
Message-ID: <346423.patch.962d90bf45c1@nixpkgs.nixlore.dev>
In-Reply-To: <346423@nixpkgs.nixlore.dev>
References: <346423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346423/commits/962d90bf45c13ab35ad5d146808cf252c341a06c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hall/package.nix        | 45 +++++++++++++++++++
 .../tools/guile/guile-hall/default.nix        | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-hall/package.nix
 delete mode 100644 pkgs/development/tools/guile/guile-hall/default.nix

diff --git a/pkgs/by-name/gu/guile-hall/package.nix b/pkgs/by-name/gu/guile-hall/package.nix
new file mode 100644
index 000000000000..3c57fb4da8ce
--- /dev/null
+++ b/pkgs/by-name/gu/guile-hall/package.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config
+, texinfo, makeWrapper, guile, guile-config }:
+
+stdenv.mkDerivation rec {
+  pname = "guile-hall";
+  version = "0.4.1";
+
+  src = fetchFromGitLab {
+    owner = "a-sassmannshausen";
+    repo = "guile-hall";
+    rev = version;
+    hash = "sha256-TUCN8kW44X6iGbSJURurcz/Tc2eCH1xgmXH1sMOMOXs=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config texinfo makeWrapper ];
+
+  buildInputs = [ guile guile-config ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  postInstall = ''
+    wrapProgram $out/bin/hall \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export HOME=$TMPDIR
+    $out/bin/hall --version | grep ${version} > /dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Project manager and build tool for GNU guile";
+    mainProgram = "hall";
+    homepage = "https://gitlab.com/a-sassmannshausen/guile-hall";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/development/tools/guile/guile-hall/default.nix b/pkgs/development/tools/guile/guile-hall/default.nix
deleted file mode 100644
index 3c57fb4da8ce..000000000000
--- a/pkgs/development/tools/guile/guile-hall/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config
-, texinfo, makeWrapper, guile, guile-config }:
-
-stdenv.mkDerivation rec {
-  pname = "guile-hall";
-  version = "0.4.1";
-
-  src = fetchFromGitLab {
-    owner = "a-sassmannshausen";
-    repo = "guile-hall";
-    rev = version;
-    hash = "sha256-TUCN8kW44X6iGbSJURurcz/Tc2eCH1xgmXH1sMOMOXs=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config texinfo makeWrapper ];
-
-  buildInputs = [ guile guile-config ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  postInstall = ''
-    wrapProgram $out/bin/hall \
-      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
-      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    export HOME=$TMPDIR
-    $out/bin/hall --version | grep ${version} > /dev/null
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    description = "Project manager and build tool for GNU guile";
-    mainProgram = "hall";
-    homepage = "https://gitlab.com/a-sassmannshausen/guile-hall";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb21c8757ac0..76ac3989e23a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17851,8 +17851,6 @@ with pkgs;
 
   guff = callPackage ../tools/graphics/guff { };
 
-  guile-hall = callPackage ../development/tools/guile/guile-hall { };
-
   gwrap = g-wrap;
   g-wrap = callPackage ../by-name/g-/g-wrap/package.nix {
     guile = guile_2_2;
