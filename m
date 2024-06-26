From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etc.overlay: fix cross-build
Date: Wed, 26 Jun 2024 17:12:50 +0000
Message-ID: <322695.patch.0f89f4750571@nixpkgs.nixlore.dev>
In-Reply-To: <322695@nixpkgs.nixlore.dev>
References: <322695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322695/commits/0f89f47505711bd50df4400ab3f16421888cbd3b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04efc006a4ebb9641952976667edbe43dc3e6bbf)
---
 nixos/modules/system/etc/etc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 80ca69e495e9..0411faee6ebb 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -64,9 +64,9 @@ let
 
   etcHardlinks = filter (f: f.mode != "symlink" && f.mode != "direct-symlink") etc';
 
-  build-composefs-dump = pkgs.runCommand "build-composefs-dump.py"
+  build-composefs-dump = pkgs.buildPackages.runCommand "build-composefs-dump.py"
     {
-      buildInputs = [ pkgs.python3 ];
+      buildInputs = [ pkgs.buildPackages.python3 ];
     } ''
     install ${./build-composefs-dump.py} $out
     patchShebangs --host $out
