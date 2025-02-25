From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flashprog: Enable nix update script
Date: Tue, 25 Feb 2025 15:36:37 +0000
Message-ID: <385048.patch.e6d2fecccb34@nixpkgs.nixlore.dev>
In-Reply-To: <385048@nixpkgs.nixlore.dev>
References: <385048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385048/commits/e6d2fecccb3433506d7f39f25d29e8db88e6c839
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index df6d0cf042c1..d1ced8258354 100644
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
@@ -51,6 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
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
