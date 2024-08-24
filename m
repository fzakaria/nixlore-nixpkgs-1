From: "Sergei Zimmerman" <serjtsimmerman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rathole: move to pkgs/by-name
Date: Sat, 24 Aug 2024 21:42:27 +0000
Message-ID: <337095.patch.bdbf8538e173@nixpkgs.nixlore.dev>
In-Reply-To: <337095@nixpkgs.nixlore.dev>
References: <337095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337095/commits/bdbf8538e1739620feb50b998e900e12fb2cee47
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rathole/package.nix       | 48 +++++++++++++++++++++++
 pkgs/tools/networking/rathole/default.nix | 48 -----------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 48 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ra/rathole/package.nix
 delete mode 100644 pkgs/tools/networking/rathole/default.nix

diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
new file mode 100644
index 000000000000..4cd63d458e26
--- /dev/null
+++ b/pkgs/by-name/ra/rathole/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, nixosTests
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rathole";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "rapiz1";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-YfLzR1lHk+0N3YU1XTNxz+KE1S3xaiKJk0zASm6cr1s=";
+  };
+
+  cargoHash = "sha256-UyQXAUPnp32THZJAs/p3bIXZjcXTvjy207QBVLCfkr8=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    CoreServices
+  ]);
+
+  __darwinAllowLocalNetworking = true;
+
+  doCheck = false; # https://github.com/rapiz1/rathole/issues/222
+
+  passthru.tests = { inherit (nixosTests) rathole; };
+
+  meta = with lib; {
+    description = "Reverse proxy for NAT traversal";
+    homepage = "https://github.com/rapiz1/rathole";
+    changelog = "https://github.com/rapiz1/rathole/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "rathole";
+  };
+}
diff --git a/pkgs/tools/networking/rathole/default.nix b/pkgs/tools/networking/rathole/default.nix
deleted file mode 100644
index 8453792e703e..000000000000
--- a/pkgs/tools/networking/rathole/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, pkg-config
-, openssl
-, nixosTests
-, CoreServices
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rathole";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "rapiz1";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-YfLzR1lHk+0N3YU1XTNxz+KE1S3xaiKJk0zASm6cr1s=";
-  };
-
-  cargoHash = "sha256-UyQXAUPnp32THZJAs/p3bIXZjcXTvjy207QBVLCfkr8=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  doCheck = false; # https://github.com/rapiz1/rathole/issues/222
-
-  passthru.tests = { inherit (nixosTests) rathole; };
-
-  meta = with lib; {
-    description = "Reverse proxy for NAT traversal";
-    homepage = "https://github.com/rapiz1/rathole";
-    changelog = "https://github.com/rapiz1/rathole/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
-    mainProgram = "rathole";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f3741a71ad7..47a30559fbd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18732,10 +18732,6 @@ with pkgs;
 
   ran = callPackage ../servers/http/ran { };
 
-  rathole = callPackage ../tools/networking/rathole {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   retry = callPackage ../tools/system/retry { };
 
   rizin = pkgs.callPackage ../development/tools/analysis/rizin { };
