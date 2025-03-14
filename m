From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hdr10plus_tool: enable package tests
Date: Fri, 14 Mar 2025 20:28:47 +0000
Message-ID: <389931.patch.822c3605c831@nixpkgs.nixlore.dev>
In-Reply-To: <389931@nixpkgs.nixlore.dev>
References: <389931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389931/commits/822c3605c83115d5a97e97fcbebc56d49534d8bb
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index ae71c8c8f277..784525fad02a 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   fontconfig,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -25,12 +26,15 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ fontconfig ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  preCheck = ''
+    export FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf";
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
 
-  doCheck = false;
-
   meta = with lib; {
     description = "CLI utility to work with HDR10+ in HEVC files.";
     homepage = "https://github.com/quietvoid/hdr10plus_tool";
