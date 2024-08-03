From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] railway: move to pkgs/by-name
Date: Sat, 03 Aug 2024 04:31:13 +0000
Message-ID: <331918.patch.9246489a8af4@nixpkgs.nixlore.dev>
In-Reply-To: <331918@nixpkgs.nixlore.dev>
References: <331918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331918/commits/9246489a8af4a093f60460ce0e07e63072edcdfd
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix        | 49 ++++++++++++++++++++++
 pkgs/development/tools/railway/default.nix | 49 ----------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 49 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/ra/railway/package.nix
 delete mode 100644 pkgs/development/tools/railway/default.nix

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
new file mode 100644
index 000000000000..5656ed8457ae
--- /dev/null
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  darwin,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+}:
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "railway";
+  version = "3.11.2";
+
+  src = fetchFromGitHub {
+    owner = "railwayapp";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-uYe/8FwiMFwxpKF3wz+EOz7OUjYV37RUG7kf1ZCZX1c=";
+  };
+
+  cargoHash = "sha256-3CjKI3lIIa2H8F9Kc34NZr0D99D0aypFNwh+YPN/EZQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      CoreServices
+      Security
+      SystemConfiguration
+    ];
+
+  OPENSSL_NO_VENDOR = 1;
+
+  meta = with lib; {
+    mainProgram = "railway";
+    description = "Railway.app CLI";
+    homepage = "https://github.com/railwayapp/cli";
+    changelog = "https://github.com/railwayapp/cli/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      Crafter
+      techknowlogick
+    ];
+  };
+}
diff --git a/pkgs/development/tools/railway/default.nix b/pkgs/development/tools/railway/default.nix
deleted file mode 100644
index a7bf54716aaa..000000000000
--- a/pkgs/development/tools/railway/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  stdenv,
-  CoreServices,
-  Security,
-  SystemConfiguration,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "railway";
-  version = "3.11.2";
-
-  src = fetchFromGitHub {
-    owner = "railwayapp";
-    repo = "cli";
-    rev = "v${version}";
-    hash = "sha256-uYe/8FwiMFwxpKF3wz+EOz7OUjYV37RUG7kf1ZCZX1c=";
-  };
-
-  cargoHash = "sha256-3CjKI3lIIa2H8F9Kc34NZr0D99D0aypFNwh+YPN/EZQ=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.isDarwin [
-      CoreServices
-      Security
-      SystemConfiguration
-    ];
-
-  OPENSSL_NO_VENDOR = 1;
-
-  meta = with lib; {
-    mainProgram = "railway";
-    description = "Railway.app CLI";
-    homepage = "https://github.com/railwayapp/cli";
-    changelog = "https://github.com/railwayapp/cli/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      Crafter
-      techknowlogick
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 553bb6794a9d..c495cf3f1d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12045,10 +12045,6 @@ with pkgs;
 
   raider = callPackage ../applications/misc/raider { };
 
-  railway = callPackage ../development/tools/railway {
-    inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
-  };
-
   quota = if stdenv.isLinux then linuxquota else unixtools.quota;
 
   qvge = libsForQt5.callPackage ../applications/graphics/qvge { };
