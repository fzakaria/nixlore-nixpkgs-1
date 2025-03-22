From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] alsa-ucm-conf: 1.2.15.1 -> 1.2.15.3-unstable-2026-01-29
Date: Sat, 22 Mar 2025 10:24:42 +0000
Message-ID: <392058.patch.5cb27e1d06ce@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058/commits/5cb27e1d06ce1c910a14b4dc9629625cbff8a5d4
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index a8390137be78..d1f02fdcd655 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -1,6 +1,6 @@
 {
-  directoryListingUpdater,
-  fetchurl,
+  nix-update-script,
+  fetchFromGitHub,
   lib,
   stdenvNoCC,
   coreutils,
@@ -9,11 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alsa-ucm-conf";
-  version = "1.2.15.1";
+  version = "1.2.15.3-unstable-2026-01-29";
 
-  src = fetchurl {
-    url = "mirror://alsa/lib/alsa-ucm-conf-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-JGxdWdIXtvf0ehH9EPG3ZtJavLDZyZavMHm7nJrFobA=";
+  src = fetchFromGitHub {
+    owner = "alsa-project";
+    repo = "alsa-ucm-conf";
+    rev = "4b0668f670409e13f98ffa6ee434bac886212762";
+    hash = "sha256-CbgYe2/CTFBcjEdiJx+eVFIOmLwQRiPH47HdYbSvn3M=";
   };
 
   dontBuild = true;
@@ -37,8 +39,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = directoryListingUpdater {
-    url = "https://www.alsa-project.org/files/pub/lib/";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
   };
 
   meta = {
