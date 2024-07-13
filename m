From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] budgie-screensaver: add version test
Date: Sat, 13 Jul 2024 01:08:41 +0000
Message-ID: <326687.patch.32a481458583@nixpkgs.nixlore.dev>
In-Reply-To: <326687@nixpkgs.nixlore.dev>
References: <326687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326687/commits/32a481458583c34eed92602821d15de234a16a60
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-screensaver/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-screensaver/package.nix b/pkgs/by-name/bu/budgie-screensaver/package.nix
index f32f6522b8a2..339b800800f4 100644
--- a/pkgs/by-name/bu/budgie-screensaver/package.nix
+++ b/pkgs/by-name/bu/budgie-screensaver/package.nix
@@ -15,6 +15,7 @@
   nix-update-script,
   pkg-config,
   systemd,
+  testers,
   wrapGAppsHook3,
   xorg,
 }:
@@ -58,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
 
   passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "budgie-screensaver-command --version";
+    };
+
     updateScript = nix-update-script { };
   };
 
