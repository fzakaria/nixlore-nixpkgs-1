From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] youki: move to pkgs/by-name
Date: Sat, 24 Aug 2024 12:44:27 +0000
Message-ID: <337005.patch.3c2ef79a70f1@nixpkgs.nixlore.dev>
In-Reply-To: <337005@nixpkgs.nixlore.dev>
References: <337005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337005/commits/3c2ef79a70f13cb12f1e1ae10cf4a41b84b5d854
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/youki/default.nix          | 62 -------------------
 pkgs/by-name/yo/youki/package.nix             | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/youki/default.nix
 create mode 100644 pkgs/by-name/yo/youki/package.nix

diff --git a/pkgs/applications/virtualization/youki/default.nix b/pkgs/applications/virtualization/youki/default.nix
deleted file mode 100644
index 8e5d57ae7a36..000000000000
--- a/pkgs/applications/virtualization/youki/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  installShellFiles,
-  dbus,
-  libseccomp,
-  systemd,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "youki";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-dkVnNtBfvjf47p1N5/syHqjlDVnbKRDqNJ98ym5B+mg=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-
-  buildInputs = [
-    dbus
-    libseccomp
-    systemd
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd youki \
-      --bash <($out/bin/youki completion -s bash) \
-      --fish <($out/bin/youki completion -s fish) \
-      --zsh <($out/bin/youki completion -s zsh)
-  '';
-
-  cargoBuildFlags = [
-    "-p"
-    "youki"
-  ];
-  cargoTestFlags = [
-    "-p"
-    "youki"
-  ];
-
-  cargoHash = "sha256-Nv1LAkWYwWb0Izvd7UlKU4wx3vVkmO9Rcpt6AuTwObU=";
-
-  meta = with lib; {
-    description = "Container runtime written in Rust";
-    homepage = "https://containers.github.io/youki/";
-    changelog = "https://github.com/containers/youki/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ builditluc ];
-    platforms = platforms.linux;
-    mainProgram = "youki";
-  };
-}
diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
new file mode 100644
index 000000000000..8e5d57ae7a36
--- /dev/null
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  dbus,
+  libseccomp,
+  systemd,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "youki";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-dkVnNtBfvjf47p1N5/syHqjlDVnbKRDqNJ98ym5B+mg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    dbus
+    libseccomp
+    systemd
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd youki \
+      --bash <($out/bin/youki completion -s bash) \
+      --fish <($out/bin/youki completion -s fish) \
+      --zsh <($out/bin/youki completion -s zsh)
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "youki"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "youki"
+  ];
+
+  cargoHash = "sha256-Nv1LAkWYwWb0Izvd7UlKU4wx3vVkmO9Rcpt6AuTwObU=";
+
+  meta = with lib; {
+    description = "Container runtime written in Rust";
+    homepage = "https://containers.github.io/youki/";
+    changelog = "https://github.com/containers/youki/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ builditluc ];
+    platforms = platforms.linux;
+    mainProgram = "youki";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004007fb0b72..525093673ba3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34857,8 +34857,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
   };
 
-  youki = callPackage ../applications/virtualization/youki { };
-
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
     ffmpegSupport = false;
