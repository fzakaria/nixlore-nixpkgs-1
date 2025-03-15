From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dovi-tool: update libdovi on update
Date: Sat, 15 Mar 2025 18:05:44 +0000
Message-ID: <390195.patch.c14da74795b3@nixpkgs.nixlore.dev>
In-Reply-To: <390195@nixpkgs.nixlore.dev>
References: <390195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390195/commits/c14da74795b3044d2f1f5de3aded50a27c12fcde
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovi-tool/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
index 1c08f738a2e5..4ebb98bd54ac 100644
--- a/pkgs/by-name/do/dovi-tool/package.nix
+++ b/pkgs/by-name/do/dovi-tool/package.nix
@@ -5,7 +5,11 @@
   pkg-config,
   fontconfig,
   versionCheckHook,
-  nix-update-script,
+  writeShellApplication,
+  libdovi,
+  nixVersions,
+  nix-update,
+  tomlq,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -42,7 +46,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-${finalAttrs.pname}";
+    runtimeInputs = [
+      nixVersions.latest
+      nix-update
+      tomlq
+    ];
+
+    text = ''
+      nix-update ${finalAttrs.pname}
+      src="$(nix eval -f . --raw ${finalAttrs.pname}.src)"
+      libver="$(tq -f "$src/dolby_vision/Cargo.toml" package.version)"
+      nix-update ${libdovi.pname} --version "$libver"
+    '';
+  });
 
   meta = {
     description = "CLI tool combining multiple utilities for working with Dolby Vision";
