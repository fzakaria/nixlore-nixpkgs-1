From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] flashprog: Enable nix update script
Date: Fri, 21 Feb 2025 03:15:17 +0000
Message-ID: <383830.patch.6d3444f8140f@nixpkgs.nixlore.dev>
In-Reply-To: <383830@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830/commits/6d3444f8140fdb2f3e328e4eb41d379015b0ddfa
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 67c5805073a2..64b6c5d57825 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -1,6 +1,7 @@
 {
   fetchgit,
   fetchpatch,
+  gitUpdater,
   lib,
   libftdi1,
   libgpiod,
@@ -60,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 util/50-flashprog.rules "$out/lib/udev/rules.d/50-flashprog.rules"
   '';
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^[0-9\\.]+$";
+  };
+
   meta = with lib; {
     homepage = "https://flashprog.org";
     description = "Utility for reading, writing, erasing and verifying flash ROM chips";
