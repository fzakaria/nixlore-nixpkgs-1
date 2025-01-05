From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keyscope: migrate to pkgs/by-name
Date: Sun, 05 Jan 2025 21:24:44 +0000
Message-ID: <371261.patch.af7ff9f279aa@nixpkgs.nixlore.dev>
In-Reply-To: <371261@nixpkgs.nixlore.dev>
References: <371261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371261/commits/af7ff9f279aac67d6995764a1935c4d3540360eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyscope/package.nix     | 47 +++++++++++++++++++
 pkgs/tools/security/keyscope/default.nix | 59 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 47 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/ke/keyscope/package.nix
 delete mode 100644 pkgs/tools/security/keyscope/default.nix

diff --git a/pkgs/by-name/ke/keyscope/package.nix b/pkgs/by-name/ke/keyscope/package.nix
new file mode 100644
index 000000000000..35cc09b98f71
--- /dev/null
+++ b/pkgs/by-name/ke/keyscope/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "keyscope";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "spectralops";
+    repo = "keyscope";
+    tag = "v${version}";
+    hash = "sha256-2DhKiQixhTCQD/SYIQa+o1kzEsslu6wAReuWr0rTrH8=";
+  };
+
+  cargoHash = "sha256-01Q5qCH0VIdO9dpcZxp8wbSjeON9N2C+0qa/2CvMHrc=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  # build script tries to get information from git
+  postPatch = ''
+    echo "fn main() {}" > build.rs
+  '';
+
+  VERGEN_GIT_SEMVER = "v${version}";
+
+  # Test require network access
+  doCheck = false;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Key and secret workflow (validation, invalidation, etc.) tool";
+    homepage = "https://github.com/spectralops/keyscope";
+    changelog = "https://github.com/spectralops/keyscope/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ figsoda ];
+    mainProgram = "keyscope";
+  };
+}
diff --git a/pkgs/tools/security/keyscope/default.nix b/pkgs/tools/security/keyscope/default.nix
deleted file mode 100644
index 32f9fa842302..000000000000
--- a/pkgs/tools/security/keyscope/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  DiskArbitration,
-  fetchFromGitHub,
-  Foundation,
-  gitUpdater,
-  IOKit,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  Security,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "keyscope";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "spectralops";
-    repo = "keyscope";
-    tag = "v${version}";
-    hash = "sha256-2DhKiQixhTCQD/SYIQa+o1kzEsslu6wAReuWr0rTrH8=";
-  };
-
-  cargoHash = "sha256-01Q5qCH0VIdO9dpcZxp8wbSjeON9N2C+0qa/2CvMHrc=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      DiskArbitration
-      Foundation
-      IOKit
-      Security
-    ];
-
-  # build script tries to get information from git
-  postPatch = ''
-    echo "fn main() {}" > build.rs
-  '';
-
-  VERGEN_GIT_SEMVER = "v${version}";
-
-  # Test require network access
-  doCheck = false;
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Key and secret workflow (validation, invalidation, etc.) tool";
-    homepage = "https://github.com/spectralops/keyscope";
-    changelog = "https://github.com/spectralops/keyscope/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ figsoda ];
-    mainProgram = "keyscope";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3327d4a79f0b..fa376aafbd96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3907,10 +3907,6 @@ with pkgs;
 
   keybase-gui = callPackage ../tools/security/keybase/gui.nix { };
 
-  keyscope = callPackage ../tools/security/keyscope {
-    inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation IOKit Security;
-  };
-
   keystore-explorer = callPackage ../applications/misc/keystore-explorer {
     jdk = jdk11;
   };
