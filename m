From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] budgie-screensaver: modernize
Date: Mon, 15 Jul 2024 15:37:58 +0000
Message-ID: <327402.patch.94d8f9bcaa5f@nixpkgs.nixlore.dev>
In-Reply-To: <327402@nixpkgs.nixlore.dev>
References: <327402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327402/commits/94d8f9bcaa5fdfc80912ee32f2c14cf810f3a8ff
X-GitHub-Login: Montmorency
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-screensaver/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-screensaver/package.nix b/pkgs/by-name/bu/budgie-screensaver/package.nix
index dc1ad85634c9..1010ffd9c646 100644
--- a/pkgs/by-name/bu/budgie-screensaver/package.nix
+++ b/pkgs/by-name/bu/budgie-screensaver/package.nix
@@ -12,6 +12,7 @@
   linux-pam,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
   systemd,
   wrapGAppsHook3,
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BuddiesOfBudgie";
     repo = "budgie-screensaver";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-N8x9hdbaMDisTbQPJedNO4UMLnCn+Q2hhm4udJZgQlc=";
+    hash = "sha256-N8x9hdbaMDisTbQPJedNO4UMLnCn+Q2hhm4udJZgQlc=";
   };
 
   nativeBuildInputs = [
@@ -51,12 +52,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Fork of old GNOME Screensaver for purposes of providing an authentication prompt on wake";
     homepage = "https://github.com/BuddiesOfBudgie/budgie-screensaver";
+    changelog = "https://github.com/BuddiesOfBudgie/budgie-screensaver/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = lib.teams.budgie.members;
     mainProgram = "budgie-screensaver";
     platforms = lib.platforms.linux;
-    maintainers = lib.teams.budgie.members;
-    license = lib.licenses.gpl2Only;
   };
 })
