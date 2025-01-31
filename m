From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "qemu: remove broken symlink"
Date: Fri, 31 Jan 2025 16:57:17 +0000
Message-ID: <378316.patch.25f794db5887@nixpkgs.nixlore.dev>
In-Reply-To: <378316@nixpkgs.nixlore.dev>
References: <378316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378316/commits/25f794db5887e7edf40afc3b1f0593d3d7de4ef8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bc002a41809b6621019d673cec1567714aedeb49.

Hook is fixed now.
---
 pkgs/applications/virtualization/qemu/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 9009bb618acd..63675696b3b3 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -226,9 +226,6 @@ stdenv.mkDerivation (finalAttrs: {
     # injected by the pkgsStatic stdenv
     # <https://github.com/NixOS/nixpkgs/issues/83667>
     rm -f $out/nix-support/propagated-build-inputs
-  '' + lib.optionalString finalAttrs.separateDebugInfo ''
-    # HACK: remove broken symlink created by hook
-    rm $debug/lib/debug/s390-ccw.img
   '';
   preBuild = "cd build";
 
