From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wrapGAppsNoGuiHook: only use dconf if available
Date: Sun, 09 Feb 2025 10:52:58 +0000
Message-ID: <380595.patch.f43640b28fb3@nixpkgs.nixlore.dev>
In-Reply-To: <380595@nixpkgs.nixlore.dev>
References: <380595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380595/commits/f43640b28fb35cb2f30a62c2dcbce15bb36659f3
X-GitHub-Login: alyssais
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
