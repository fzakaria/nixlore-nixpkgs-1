From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deploy-rs: move to by-name
Date: Sun, 25 Aug 2024 03:28:37 +0000
Message-ID: <337160.patch.6eff98293278@nixpkgs.nixlore.dev>
In-Reply-To: <337160@nixpkgs.nixlore.dev>
References: <337160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337160/commits/6eff98293278b4502539bc5fad6c25caa8afa6fc
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deploy-rs/package.nix         | 33 ++++++++++++++++++
 .../package-management/deploy-rs/default.nix  | 34 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 33 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/de/deploy-rs/package.nix
 delete mode 100644 pkgs/tools/package-management/deploy-rs/default.nix

diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
new file mode 100644
index 000000000000..08d83e701d0d
--- /dev/null
+++ b/pkgs/by-name/de/deploy-rs/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, darwin
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "deploy-rs";
+  version = "unstable-2024-02-16";
+
+  src = fetchFromGitHub {
+    owner = "serokell";
+    repo = "deploy-rs";
+    rev = "0a0187794ac7f7a1e62cda3dabf8dc041f868790";
+    hash = "sha256-dTGGw2y8wvfjr+J9CjQbfdulOq72hUG17HXVNxpH1yE=";
+  };
+
+  cargoHash = "sha256-Vo/45cZM/sBAaoikhEwCvduhMQjurwSZwCjwrIQn7IA=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  meta = with lib; {
+    description = "Multi-profile Nix-flake deploy tool";
+    homepage = "https://github.com/serokell/deploy-rs";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ teutat3s ];
+    mainProgram = "deploy";
+  };
+}
diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
deleted file mode 100644
index ad656ca385e4..000000000000
--- a/pkgs/tools/package-management/deploy-rs/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, CoreServices
-, SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "deploy-rs";
-  version = "unstable-2024-02-16";
-
-  src = fetchFromGitHub {
-    owner = "serokell";
-    repo = "deploy-rs";
-    rev = "0a0187794ac7f7a1e62cda3dabf8dc041f868790";
-    hash = "sha256-dTGGw2y8wvfjr+J9CjQbfdulOq72hUG17HXVNxpH1yE=";
-  };
-
-  cargoHash = "sha256-Vo/45cZM/sBAaoikhEwCvduhMQjurwSZwCjwrIQn7IA=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    CoreServices
-    SystemConfiguration
-  ];
-
-  meta = with lib; {
-    description = "Multi-profile Nix-flake deploy tool";
-    homepage = "https://github.com/serokell/deploy-rs";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ teutat3s ];
-    mainProgram = "deploy";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff352964cc01..95c66ea41521 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38122,10 +38122,6 @@ with pkgs;
 
   dell-530cdn = callPackage ../misc/drivers/dell-530cdn { };
 
-  deploy-rs = callPackage ../tools/package-management/deploy-rs {
-    inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
-  };
-
   dockutil = callPackage ../os-specific/darwin/dockutil { };
 
   eiciel = callPackage ../tools/filesystems/eiciel { };
