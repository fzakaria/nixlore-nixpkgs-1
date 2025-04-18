From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t-rec: move to by-name
Date: Fri, 18 Apr 2025 04:29:57 +0000
Message-ID: <399645.patch.91515e02ae29@nixpkgs.nixlore.dev>
In-Reply-To: <399645@nixpkgs.nixlore.dev>
References: <399645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399645/commits/91515e02ae291e317187cdc1f7346b672680114b
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t-/t-rec/package.nix | 58 +++++++++++++++++++++++++++++++
 pkgs/misc/t-rec/default.nix       | 58 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/t-/t-rec/package.nix
 delete mode 100644 pkgs/misc/t-rec/default.nix

diff --git a/pkgs/by-name/t-/t-rec/package.nix b/pkgs/by-name/t-/t-rec/package.nix
new file mode 100644
index 000000000000..b9b13483c7f5
--- /dev/null
+++ b/pkgs/by-name/t-/t-rec/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  imagemagick,
+  libiconv,
+  ffmpeg,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "t-rec";
+  version = "0.7.9";
+
+  src = fetchFromGitHub {
+    owner = "sassman";
+    repo = "t-rec-rs";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-aQX+JJ2MwzzxJkA1vsE8JqvYpWtqyycvycPc2pyFU7g=";
+  };
+
+  cargoHash = "sha256-AgSYM2a9XGH2X4dcp5CSMnt0Bq/5XT8C3g1R2UX4mLY=";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs =
+    [ imagemagick ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+    ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/t-rec" --prefix PATH : "${
+      lib.makeBinPath [
+        imagemagick
+        ffmpeg
+      ]
+    }"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blazingly fast terminal recorder that generates animated gif images for the web written in rust";
+    homepage = "https://github.com/sassman/t-rec-rs";
+    changelog = "https://github.com/sassman/t-rec-rs/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Only ];
+    maintainers = with lib.maintainers; [
+      hoverbear
+      matthiasbeyer
+    ];
+    mainProgram = "t-rec";
+  };
+})
diff --git a/pkgs/misc/t-rec/default.nix b/pkgs/misc/t-rec/default.nix
deleted file mode 100644
index b9b13483c7f5..000000000000
--- a/pkgs/misc/t-rec/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  makeWrapper,
-  imagemagick,
-  libiconv,
-  ffmpeg,
-  versionCheckHook,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "t-rec";
-  version = "0.7.9";
-
-  src = fetchFromGitHub {
-    owner = "sassman";
-    repo = "t-rec-rs";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-aQX+JJ2MwzzxJkA1vsE8JqvYpWtqyycvycPc2pyFU7g=";
-  };
-
-  cargoHash = "sha256-AgSYM2a9XGH2X4dcp5CSMnt0Bq/5XT8C3g1R2UX4mLY=";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs =
-    [ imagemagick ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-    ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/t-rec" --prefix PATH : "${
-      lib.makeBinPath [
-        imagemagick
-        ffmpeg
-      ]
-    }"
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Blazingly fast terminal recorder that generates animated gif images for the web written in rust";
-    homepage = "https://github.com/sassman/t-rec-rs";
-    changelog = "https://github.com/sassman/t-rec-rs/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [
-      hoverbear
-      matthiasbeyer
-    ];
-    mainProgram = "t-rec";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74462d6bb175..cfab10ea016b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16411,8 +16411,6 @@ with pkgs;
 
   tests-stdenv-gcc-stageCompare = callPackage ../test/stdenv/gcc-stageCompare.nix { };
 
-  t-rec = callPackage ../misc/t-rec { };
-
   twinkle = qt5.callPackage ../applications/networking/instant-messengers/twinkle { };
 
   terminal-typeracer = callPackage ../applications/misc/terminal-typeracer {
