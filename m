From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] sccache: enable tests
Date: Fri, 11 Dec 2026 23:23:23 +0000
Message-ID: <601084.patch.9e817413e03c@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/9e817413e03ca9517d5e0a51032ab9f41676bda3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 33 ++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index cbdcfa224466..8d82a666f4ae 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   aws-lc,
   pkg-config,
   openssl,
   zstd,
+  cacert,
   versionCheckHook,
   nix-update-script,
   distributed ? false,
@@ -26,6 +28,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-sFEYobNmhdfTQt+uXHQQx4RnQmmc0nB2bJToqauV1es=";
 
+  patches = [
+    # Let tests find the incremental session under cargoCheckHook's build target
+    # https://github.com/mozilla/sccache/pull/3111
+    (fetchpatch {
+      name = "tests-search-incremental-session.patch";
+      url = "https://github.com/mozilla/sccache/commit/810d3c10b24f01947c3e3d9df7513f8b20cc8835.patch";
+      hash = "sha256-6EIYuDowFuOYKQcCGMDhzXlAp/+2D1VF3Bwhv5kpOFM=";
+    })
+    # Let tests run without /usr/bin/env in the build sandbox
+    # https://github.com/mozilla/sccache/pull/3112
+    (fetchpatch {
+      name = "tests-no-usr-bin-env.patch";
+      url = "https://github.com/mozilla/sccache/commit/e32db5d5251a0a1a2199a2860f31dabcdad0e7ac.patch";
+      hash = "sha256-EC+Dg4q6kTkg4lm8ohWowupLN6Mi9Zq2lVCLget6Vqg=";
+    })
+    # Let tests build their test crate without network access
+    # https://github.com/mozilla/sccache/pull/3113
+    (fetchpatch {
+      name = "tests-vendor-itoa.patch";
+      url = "https://github.com/mozilla/sccache/commit/76bb7771c6dc0c159ad886603636a7a33b9f810b.patch";
+      hash = "sha256-1OZOlsu0TLYYp5HArYiWMtLbYTaGbMNm7Tw+wbsn7is=";
+    })
+  ];
+
   buildFeatures = lib.optionals distributed [
     "dist-client"
     "dist-server"
@@ -40,9 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  # Tests fail because of client server setup which is not possible inside the
-  # pure environment, see https://github.com/mozilla/sccache/issues/460
-  doCheck = false;
+  nativeCheckInputs = lib.optionals distributed [
+    # The dist-server tests make HTTPS requests
+    cacert
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
