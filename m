From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-typify: 0.0.14 -> 0.1.0
Date: Fri, 09 Aug 2024 23:36:02 +0000
Message-ID: <333558.patch.9b82f8625b87@nixpkgs.nixlore.dev>
In-Reply-To: <333558@nixpkgs.nixlore.dev>
References: <333558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333558/commits/9b82f8625b87f4485a4df8d404c7844bc655a86f
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-typify/package.nix | 43 ++++++++++++++++++------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index e8bf2013f935..40e30350f5e7 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -1,35 +1,58 @@
-{ lib, rustfmt, rustPlatform, fetchFromGitHub, gitUpdater }:
+{
+  lib,
+  rustfmt,
+  rustPlatform,
+  fetchFromGitHub,
+  gitUpdater,
+  makeWrapper,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-typify";
-  version = "0.0.14";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "typify";
     rev = "v${version}";
-    hash = "sha256-Clwm5hRjPPPRB6xpO8YOGpqnyNFtsSMkPbWBY3etPCI=";
+    hash = "sha256-vokhWIY5iikTyADrqxp6DIq+tJ+xdFPebDFTddJnstA=";
   };
 
-  cargoHash = "sha256-balx5xOtrWwMOFeGQkYQ2f+lcGMCJvdPqE8rH9adkfU=";
+  cargoHash = "sha256-etlZqhtRCcCBeMC4lq6BjTD4TQyWEwJf1bLKjoIDR70=";
 
-  cargoBuildFlags = [ "-p" "cargo-typify" ];
+  nativeBuildInputs = [
+    rustfmt
+    makeWrapper
+  ];
 
-  nativeCheckInputs = [ rustfmt ];
+  cargoBuildFlags = [
+    "--package"
+    "cargo-typify"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "cargo-typify"
+  ];
+
+  strictDeps = true;
 
   preCheck = ''
     # cargo-typify depends on rustfmt-wrapper, which requires RUSTFMT:
     export RUSTFMT="${lib.getExe rustfmt}"
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/cargo-typify \
+      --set RUSTFMT "${lib.getExe rustfmt}"
+  '';
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = with lib; {
+  meta = {
     description = "JSON Schema to Rust type converter";
     mainProgram = "cargo-typify";
     homepage = "https://github.com/oxidecomputer/typify";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ david-r-cox ];
-    broken = true;
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ david-r-cox ];
   };
 }
