From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gping: add nix update script
Date: Thu, 09 Jan 2025 00:53:49 +0000
Message-ID: <372259.patch.ddaad969c764@nixpkgs.nixlore.dev>
In-Reply-To: <372259@nixpkgs.nixlore.dev>
References: <372259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372259/commits/ddaad969c764109414bc2e66b7801f3c6d7bc545
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gping/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
index bef6abcf64ab..62c36d0b1db7 100644
--- a/pkgs/tools/networking/gping/default.nix
+++ b/pkgs/tools/networking/gping/default.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   iputils,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -42,6 +43,8 @@ rustPlatform.buildRustPackage rec {
 
   versionCheckProgramArg = [ "--version" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ping, but with a graph";
     homepage = "https://github.com/orf/gping";
