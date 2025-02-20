From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] wrapGAppsNoGuiHook: only use dconf if available
Date: Thu, 20 Feb 2025 03:45:00 +0000
Message-ID: <383547.patch.160c79845e7a@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/160c79845e7ace59f2c6f3efc7f29f8684be341f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better have as much as possible working than an eval failure.
---
 pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index df134ddd63cc..0ff6305fe5de 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -8,6 +8,7 @@
   gtk3,
   librsvg,
   dconf,
+  withDconf ? !stdenv.targetPlatform.isDarwin && lib.meta.availableOn stdenv.targetPlatform dconf,
   callPackage,
   wrapGAppsHook3,
   targetPackages,
@@ -41,7 +42,7 @@ makeSetupHook {
       # TODO: remove this, packages should depend on GTK explicitly.
       gtk3
     ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    ++ lib.optionals withDconf [
       # It is highly probable that a program will use GSettings,
       # at minimum through GTK file chooser dialogue.
       # Let’s add a GIO module for “dconf” GSettings backend
