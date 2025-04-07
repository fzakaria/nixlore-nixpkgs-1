From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiksink: Migrate to by-name
Date: Mon, 07 Apr 2025 21:35:18 +0000
Message-ID: <396922.patch.00ca496abc54@nixpkgs.nixlore.dev>
In-Reply-To: <396922@nixpkgs.nixlore.dev>
References: <396922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396922/commits/00ca496abc541449c83f52368d96129767158439
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format nix script with nixfmt

Attempt to fix rebuild in migration with Darwin.

Remove stdenv for rust environment
---
 pkgs/by-name/hi/hiksink/package.nix | 38 +++++++++++++++++++++++++
 pkgs/tools/misc/hiksink/default.nix | 44 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 ---
 3 files changed, 38 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/hi/hiksink/package.nix
 delete mode 100644 pkgs/tools/misc/hiksink/default.nix

diff --git a/pkgs/by-name/hi/hiksink/package.nix b/pkgs/by-name/hi/hiksink/package.nix
new file mode 100644
index 000000000000..f9a361179d69
--- /dev/null
+++ b/pkgs/by-name/hi/hiksink/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hiksink";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "CornerBit";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-k/cBCc7DywyBbAzCRCHdrOVmo+QVCsSgDn8hcyTIUI8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-P5h0jYSSy6i30g93Jor98vOmniJCA4eMyQkI8TLfbN8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "Tool to convert Hikvision camera events to MQTT";
+    homepage = "https://github.com/CornerBit/HikSink";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "hik_sink";
+  };
+}
diff --git a/pkgs/tools/misc/hiksink/default.nix b/pkgs/tools/misc/hiksink/default.nix
deleted file mode 100644
index fb2fd6df3fe5..000000000000
--- a/pkgs/tools/misc/hiksink/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  Security,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hiksink";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "CornerBit";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-k/cBCc7DywyBbAzCRCHdrOVmo+QVCsSgDn8hcyTIUI8=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-P5h0jYSSy6i30g93Jor98vOmniJCA4eMyQkI8TLfbN8=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Security
-    ];
-
-  meta = with lib; {
-    description = "Tool to convert Hikvision camera events to MQTT";
-    homepage = "https://github.com/CornerBit/HikSink";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "hik_sink";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..d2eb7a8d40cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2496,10 +2496,6 @@ with pkgs;
     buildGoModule = buildGo123Module;
   };
 
-  hiksink = callPackage ../tools/misc/hiksink {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
