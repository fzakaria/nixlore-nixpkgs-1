From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] budgie-screensaver: add version test
Date: Mon, 15 Jul 2024 15:38:00 +0000
Message-ID: <327402.patch.32a481458583@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/32a481458583c34eed92602821d15de234a16a60
X-GitHub-Login: Montmorency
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
 
