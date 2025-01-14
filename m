From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemctl-tui: 0.3.8 -> 0.3.9
Date: Tue, 14 Jan 2025 06:57:57 +0000
Message-ID: <373651.patch.8ee57a925ec9@nixpkgs.nixlore.dev>
In-Reply-To: <373651@nixpkgs.nixlore.dev>
References: <373651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373651/commits/8ee57a925ec9eb76871109012fda005140c53fa3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rgwood/systemctl-tui/compare/v0.3.8...v0.3.9

Changelog: https://github.com/rgwood/systemctl-tui/releases/tag/v0.3.9
---
 pkgs/by-name/sy/systemctl-tui/package.nix | 26 ++++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sy/systemctl-tui/package.nix b/pkgs/by-name/sy/systemctl-tui/package.nix
index c220fcc8547a..bef931fc92f4 100644
--- a/pkgs/by-name/sy/systemctl-tui/package.nix
+++ b/pkgs/by-name/sy/systemctl-tui/package.nix
@@ -1,30 +1,32 @@
 {
   lib,
   rustPlatform,
-  fetchCrate,
-  stdenv,
-  darwin,
+  fetchFromGitHub,
+  versionCheckHook,
   nix-update-script,
-  testers,
-  systemctl-tui,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "systemctl-tui";
-  version = "0.3.8";
+  version = "0.3.9";
 
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-i2PKSvjsrITLp3a3EgfFF3IR464mkkDnh8ITLO+o0hU=";
+  src = fetchFromGitHub {
+    owner = "rgwood";
+    repo = "systemctl-tui";
+    tag = "v${version}";
+    hash = "sha256-LuE0+HxTWROFbqEqqM6464U236/7qxed7xMUkSNUK68=";
   };
 
-  cargoHash = "sha256-6cFK1wMO5VICfi3tN140XH9inQOkkSfHVogKhTHtQb8=";
+  cargoHash = "sha256-R1JV5Hp10I9DO6I2k8sQC2IXJ+U7iJ2iAzb391e895c=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.AppKit ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
 
   passthru = {
     updateScript = nix-update-script;
-    tests.version = testers.testVersion { package = systemctl-tui; };
   };
 
   meta = {
