From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk: fix build on darwin; move to by-name
Date: Sat, 02 Nov 2024 10:14:06 +0000
Message-ID: <353076.patch.f9310ec1a92a@nixpkgs.nixlore.dev>
In-Reply-To: <353076@nixpkgs.nixlore.dev>
References: <353076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353076/commits/f9310ec1a92a072f2d267b73a423ad18cfa1f07c
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk/package.nix        | 33 ++++++++++++++++++++
 pkgs/development/tools/trunk/default.nix | 38 ------------------------
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 33 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/tr/trunk/package.nix
 delete mode 100644 pkgs/development/tools/trunk/default.nix

diff --git a/pkgs/by-name/tr/trunk/package.nix b/pkgs/by-name/tr/trunk/package.nix
new file mode 100644
index 000000000000..e82b79a07bf3
--- /dev/null
+++ b/pkgs/by-name/tr/trunk/package.nix
@@ -0,0 +1,33 @@
+{ lib,
+rustPlatform,
+fetchFromGitHub,
+pkg-config,
+openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "trunk";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "trunk-rs";
+    repo = "trunk";
+    rev = "v${version}";
+    hash = "sha256-6EuSz7bFlL49l5gjoKCyRTfAWiwIHFdG0t+StvGj7f8=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+  # requires network
+  checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
+
+  cargoHash = "sha256-NfGDra5xHVY04CofTriCUspLY3f4Tiq6Wm9ON0K8jwY=";
+
+  meta = with lib; {
+    homepage = "https://github.com/trunk-rs/trunk";
+    description = "Build, bundle & ship your Rust WASM application to the web";
+    mainProgram = "trunk";
+    maintainers = with maintainers; [ freezeboy ctron ];
+    license = with licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
deleted file mode 100644
index 0acd5fc66141..000000000000
--- a/pkgs/development/tools/trunk/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib,
-stdenv,
-rustPlatform,
-fetchFromGitHub,
-pkg-config,
-openssl,
-CoreServices,
-SystemConfiguration
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "trunk";
-  version = "0.21.1";
-
-  src = fetchFromGitHub {
-    owner = "trunk-rs";
-    repo = "trunk";
-    rev = "v${version}";
-    hash = "sha256-6EuSz7bFlL49l5gjoKCyRTfAWiwIHFdG0t+StvGj7f8=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = if stdenv.hostPlatform.isDarwin
-    then [ CoreServices SystemConfiguration ]
-    else [ openssl ];
-  # requires network
-  checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
-
-  cargoHash = "sha256-NfGDra5xHVY04CofTriCUspLY3f4Tiq6Wm9ON0K8jwY=";
-
-  meta = with lib; {
-    homepage = "https://github.com/trunk-rs/trunk";
-    description = "Build, bundle & ship your Rust WASM application to the web";
-    mainProgram = "trunk";
-    maintainers = with maintainers; [ freezeboy ctron ];
-    license = with licenses; [ asl20 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f95d4e7cde6d..5267ba375507 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12887,10 +12887,6 @@ with pkgs;
 
   trezor-suite = callPackage ../applications/blockchains/trezor-suite { };
 
-  trunk = callPackage ../development/tools/trunk {
-    inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
-  };
-
   trunk-ng = callPackage ../by-name/tr/trunk-ng/package.nix {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
