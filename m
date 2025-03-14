From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hdr10plus_tool: update hdr10tool library on update
Date: Fri, 14 Mar 2025 20:46:07 +0000
Message-ID: <389935.patch.3409067258bb@nixpkgs.nixlore.dev>
In-Reply-To: <389935@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935/commits/3409067258bb0681ddd9432402b8037852ad7740
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 24 ++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index 47e95956507f..d48a20b59b72 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -5,7 +5,11 @@
   pkg-config,
   fontconfig,
   writableTmpDirAsHomeHook,
-  nix-update-script,
+  writeShellApplication,
+  hdr10plus,
+  nixVersions,
+  nix-update,
+  tomlq,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,9 +35,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf";
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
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
+      libver="$(tq -f "$src/hdr10plus/Cargo.toml" package.version)"
+      nix-update ${hdr10plus.pname} --version "$libver"
+    '';
+  });
 
   meta = {
     description = "CLI utility to work with HDR10+ in HEVC files.";
