From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actionlint: moved to by-name and modernized derivation - Removed `rec` - Formatted via nixfmt-rfc-style - Removed `with lib;`
Date: Sun, 22 Sep 2024 09:18:53 +0000
Message-ID: <343682.patch.f38d6171c94d@nixpkgs.nixlore.dev>
In-Reply-To: <343682@nixpkgs.nixlore.dev>
References: <343682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343682/commits/f38d6171c94d67bc00cb9f931737e5472d9c818e
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actionlint/package.nix        | 62 +++++++++++++++++++
 .../tools/analysis/actionlint/default.nix     | 45 --------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/ac/actionlint/package.nix
 delete mode 100644 pkgs/development/tools/analysis/actionlint/default.nix

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
new file mode 100644
index 000000000000..38090f7bebde
--- /dev/null
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  python3Packages,
+  ronn,
+  shellcheck,
+}:
+
+let
+  version = "1.7.1";
+in
+buildGoModule {
+  pname = "actionlint";
+  inherit version;
+
+  subPackages = [ "cmd/actionlint" ];
+
+  src = fetchFromGitHub {
+    owner = "rhysd";
+    repo = "actionlint";
+    rev = "v${version}";
+    hash = "sha256-nu3Bj85L68YFNE4loh548A8ik3NCj4V32FlDV8V6BEE=";
+  };
+
+  vendorHash = "sha256-ZREtrdHUD1B1Mogidp1y/kFTK+KR4qYJj1c/M+0utPM=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    ronn
+    installShellFiles
+  ];
+
+  postInstall = ''
+    ronn --roff man/actionlint.1.ronn
+    installManPage man/actionlint.1
+    wrapProgram "$out/bin/actionlint" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3Packages.pyflakes
+          shellcheck
+        ]
+      }
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/rhysd/actionlint.version=${version}"
+  ];
+
+  meta = {
+    homepage = "https://rhysd.github.io/actionlint/";
+    description = "Static checker for GitHub Actions workflow files";
+    changelog = "https://github.com/rhysd/actionlint/raw/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+    mainProgram = "actionlint";
+  };
+}
diff --git a/pkgs/development/tools/analysis/actionlint/default.nix b/pkgs/development/tools/analysis/actionlint/default.nix
deleted file mode 100644
index 417a28cd1599..000000000000
--- a/pkgs/development/tools/analysis/actionlint/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, makeWrapper
-, python3Packages
-, ronn
-, shellcheck
-}:
-
-buildGoModule rec {
-  pname = "actionlint";
-  version = "1.7.1";
-
-  subPackages = [ "cmd/actionlint" ];
-
-  src = fetchFromGitHub {
-    owner = "rhysd";
-    repo = "actionlint";
-    rev = "v${version}";
-    hash = "sha256-nu3Bj85L68YFNE4loh548A8ik3NCj4V32FlDV8V6BEE=";
-  };
-
-  vendorHash = "sha256-ZREtrdHUD1B1Mogidp1y/kFTK+KR4qYJj1c/M+0utPM=";
-
-  nativeBuildInputs = [ makeWrapper ronn installShellFiles ];
-
-  postInstall = ''
-    ronn --roff man/actionlint.1.ronn
-    installManPage man/actionlint.1
-    wrapProgram "$out/bin/actionlint" \
-      --prefix PATH : ${lib.makeBinPath [ python3Packages.pyflakes shellcheck ]}
-  '';
-
-  ldflags = [ "-s" "-w" "-X github.com/rhysd/actionlint.version=${version}" ];
-
-  meta = with lib; {
-    homepage = "https://rhysd.github.io/actionlint/";
-    description = "Static checker for GitHub Actions workflow files";
-    changelog = "https://github.com/rhysd/actionlint/raw/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ ];
-    mainProgram = "actionlint";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..f6bcdbd181a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16948,8 +16948,6 @@ with pkgs;
 
   actiona = libsForQt5.callPackage ../applications/misc/actiona { };
 
-  actionlint = callPackage ../development/tools/analysis/actionlint { };
-
   adreaper = callPackage ../tools/security/adreaper { };
 
   aeron = callPackage ../servers/aeron { };
