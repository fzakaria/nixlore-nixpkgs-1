From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sasquatch: add updateScript
Date: Mon, 10 Feb 2025 16:33:02 +0000
Message-ID: <380932.patch.da6749143cbb@nixpkgs.nixlore.dev>
In-Reply-To: <380932@nixpkgs.nixlore.dev>
References: <380932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380932/commits/da6749143cbb2e60dbfa74f0e7faf801e34f923f
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasquatch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
index 678812819eb5..4b00a24e4e0d 100644
--- a/pkgs/by-name/sa/sasquatch/package.nix
+++ b/pkgs/by-name/sa/sasquatch/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
   lz4,
   lzo,
   which,
@@ -60,6 +61,10 @@ let
       mv $out/bin/sasquatch{,-v4be}
     '';
 
+    passthru = {
+      updateScript = gitUpdater { rev-prefix = "sasquatch-v"; };
+    };
+
     meta = {
       homepage = "https://github.com/onekey-sec/sasquatch";
       description = "Set of patches to the standard unsquashfs utility (part of squashfs-tools) that attempts to add support for as many hacked-up vendor-specific SquashFS implementations as possible";
