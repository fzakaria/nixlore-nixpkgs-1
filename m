From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stalwart-cli: reuse cargoDeps from stalwart-mail
Date: Mon, 27 Jan 2025 08:59:54 +0000
Message-ID: <377252.patch.36e8d9eb9628@nixpkgs.nixlore.dev>
In-Reply-To: <377252@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252/commits/36e8d9eb9628a7d92cf54cce06b044ee9fbc25ca
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 46be3abb2f37..4ae1fa96e587 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -5,24 +5,26 @@
   stalwart-mail,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
+  inherit (stalwart-mail) src version cargoDeps;
   pname = "stalwart-cli";
-  version = stalwart-mail.version;
-  src = stalwart-mail.src;
 
-  buildAndTestSubdir = "crates/cli";
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-k0pNNLwFRLI7eHjVwHGjgrnX4moWOwoWvMiyPfGMgCo=";
+  cargoBuildFlags = [
+    "--package"
+    "stalwart-cli"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "stalwart-cli"
+  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = [ "--version" ];
 
   meta = {
+    inherit (stalwart-mail.meta) license homepage changelog;
     description = "Stalwart Mail Server CLI";
-    homepage = "https://github.com/stalwartlabs/mail-server";
-    changelog = "https://github.com/stalwartlabs/mail-server/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.agpl3Only;
     mainProgram = "stalwart-cli";
     maintainers = with lib.maintainers; [
       giomf
