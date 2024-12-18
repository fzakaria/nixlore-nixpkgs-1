From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwarfs: use versionCheckHook
Date: Wed, 18 Dec 2024 13:44:31 +0000
Message-ID: <366161.patch.bb934f49060a@nixpkgs.nixlore.dev>
In-Reply-To: <366161@nixpkgs.nixlore.dev>
References: <366161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366161/commits/bb934f49060a26c3ceca65325051f82b360929bc
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarfs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/dw/dwarfs/package.nix b/pkgs/by-name/dw/dwarfs/package.nix
index 934a54a5cd9b..a28e1823d129 100644
--- a/pkgs/by-name/dw/dwarfs/package.nix
+++ b/pkgs/by-name/dw/dwarfs/package.nix
@@ -28,6 +28,7 @@
   parallel-hashmap,
   nlohmann_json,
   libdwarf,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -107,6 +108,11 @@ stdenv.mkDerivation (finalAttrs: {
     in
     "-${lib.concatStringsSep ":" disabledTests}";
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  versionCheckProgram = "${placeholder "out"}/bin/dwarfs";
+
   meta = {
     description = "Fast high compression read-only file system";
     homepage = "https://github.com/mhx/dwarfs";
