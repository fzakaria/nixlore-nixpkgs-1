From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "cosmic-comp: remove useXWayland option"
Date: Tue, 08 Apr 2025 08:50:40 +0000
Message-ID: <397040.patch.97f108548585@nixpkgs.nixlore.dev>
In-Reply-To: <397040@nixpkgs.nixlore.dev>
References: <397040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397040/commits/97f108548585293d47d298e1e2dced1a56e8e327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2e4a752669d07a94fdcfc079a4ab18a62cf729f0.

This was merged over an objection from a package maintainer with
insufficient discussion.  We can find a better solution here.
---
 nixos/modules/services/desktop-managers/cosmic.nix | 2 +-
 pkgs/by-name/co/cosmic-comp/package.nix            | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 386070fa36f1..576cbe1438ec 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -45,7 +45,7 @@ in
         cosmic-applets
         cosmic-applibrary
         cosmic-bg
-        cosmic-comp
+        (cosmic-comp.override { useXWayland = false; })
         cosmic-edit
         cosmic-files
         config.services.displayManager.cosmic-greeter.package
diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 2f3ae72a11c6..90fb1c30c203 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -12,8 +12,10 @@
   seatd,
   udev,
   systemd,
+  xwayland,
   nix-update-script,
 
+  useXWayland ? true,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
@@ -57,6 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   dontCargoInstall = true;
 
+  preFixup = lib.optionalString useXWayland ''
+    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version"
