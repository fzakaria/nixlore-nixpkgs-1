From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screenly-cli: format with nixfmt-rfc-style
Date: Tue, 13 Aug 2024 13:29:18 +0000
Message-ID: <334390.patch.5584442fab72@nixpkgs.nixlore.dev>
In-Reply-To: <334390@nixpkgs.nixlore.dev>
References: <334390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334390/commits/5584442fab7232060f733eeeb9ec9ae4a378aa4f
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenly-cli/package.nix | 40 +++++++++++++-----------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
index b88788460f63..f508ebdf7d2a 100644
--- a/pkgs/by-name/sc/screenly-cli/package.nix
+++ b/pkgs/by-name/sc/screenly-cli/package.nix
@@ -1,12 +1,13 @@
-{ darwin
-, fetchFromGitHub
-, lib
-, perl
-, pkg-config
-, openssl
-, rustPlatform
-, stdenv
-, nix-update-script
+{
+  darwin,
+  fetchFromGitHub,
+  lib,
+  perl,
+  pkg-config,
+  openssl,
+  rustPlatform,
+  stdenv,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,14 +28,14 @@ rustPlatform.buildRustPackage rec {
     perl
   ];
 
-  buildInputs = [
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.CoreServices
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.CoreFoundation
+      darwin.apple_sdk.frameworks.CoreServices
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
+    ];
 
   passthru.updateScript = nix-update-script { };
 
@@ -44,6 +45,9 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/Screenly/cli/releases/tag/v${version}";
     license = lib.licenses.mit;
     mainProgram = "screenly";
-    maintainers = with lib.maintainers; [ jnsgruk vpetersson ];
+    maintainers = with lib.maintainers; [
+      jnsgruk
+      vpetersson
+    ];
   };
 }
