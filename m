From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lsd: move to pkgs/by-name
Date: Mon, 19 Aug 2024 17:15:41 +0000
Message-ID: <335862.patch.dac90ca0f0e5@nixpkgs.nixlore.dev>
In-Reply-To: <335862@nixpkgs.nixlore.dev>
References: <335862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335862/commits/dac90ca0f0e525b0edb1974fc9ccea8fa227a1f1
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/ls/lsd/package.nix | 54 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/lsd/default.nix | 54 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ls/lsd/package.nix
 delete mode 100644 pkgs/tools/misc/lsd/default.nix

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
new file mode 100644
index 000000000000..0d21a36841b2
--- /dev/null
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, rustPlatform
+, installShellFiles
+, darwin
+, pandoc
+, testers
+, lsd
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lsd";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "lsd-rs";
+    repo = "lsd";
+    rev = "v${version}";
+    hash = "sha256-4vf68Rga2Z+PYIdfzzmDtfjCQVbr8RWiVG29c/UDVsQ=";
+  };
+
+  cargoHash = "sha256-R+mOpZQLY6VFfxhCSk2MZmoCRGT49knBH9k4C6Z6KuQ=";
+
+  nativeBuildInputs = [ installShellFiles pandoc ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  postInstall = ''
+    pandoc --standalone --to man doc/lsd.md -o lsd.1
+    installManPage lsd.1
+
+    installShellCompletion --cmd lsd \
+      --bash $releaseDir/build/lsd-*/out/lsd.bash \
+      --fish $releaseDir/build/lsd-*/out/lsd.fish \
+      --zsh $releaseDir/build/lsd-*/out/_lsd
+  '';
+
+  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = lsd;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/lsd-rs/lsd";
+    description = "Next gen ls command";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ zowoq SuperSandro2000 ];
+    mainProgram = "lsd";
+  };
+}
diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
deleted file mode 100644
index 0d21a36841b2..000000000000
--- a/pkgs/tools/misc/lsd/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, rustPlatform
-, installShellFiles
-, darwin
-, pandoc
-, testers
-, lsd
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "lsd";
-  version = "1.1.3";
-
-  src = fetchFromGitHub {
-    owner = "lsd-rs";
-    repo = "lsd";
-    rev = "v${version}";
-    hash = "sha256-4vf68Rga2Z+PYIdfzzmDtfjCQVbr8RWiVG29c/UDVsQ=";
-  };
-
-  cargoHash = "sha256-R+mOpZQLY6VFfxhCSk2MZmoCRGT49knBH9k4C6Z6KuQ=";
-
-  nativeBuildInputs = [ installShellFiles pandoc ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
-
-  postInstall = ''
-    pandoc --standalone --to man doc/lsd.md -o lsd.1
-    installManPage lsd.1
-
-    installShellCompletion --cmd lsd \
-      --bash $releaseDir/build/lsd-*/out/lsd.bash \
-      --fish $releaseDir/build/lsd-*/out/lsd.fish \
-      --zsh $releaseDir/build/lsd-*/out/_lsd
-  '';
-
-  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = lsd;
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/lsd-rs/lsd";
-    description = "Next gen ls command";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ zowoq SuperSandro2000 ];
-    mainProgram = "lsd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9775674b0f0f..275bdb97d20d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9500,8 +9500,6 @@ with pkgs;
 
   lpcnetfreedv = callPackage ../development/libraries/lpcnetfreedv { };
 
-  lsd = callPackage ../tools/misc/lsd { };
-
   lsdvd = callPackage ../tools/cd-dvd/lsdvd { };
 
   lsyncd = callPackage ../applications/networking/sync/lsyncd {
