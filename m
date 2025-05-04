From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lifeograph: 2.0.3 -> 3.0.1
Date: Sun, 04 May 2025 08:28:03 +0000
Message-ID: <404068.patch.0f712d384a10@nixpkgs.nixlore.dev>
In-Reply-To: <404068@nixpkgs.nixlore.dev>
References: <404068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404068/commits/0f712d384a109bf9d4d4913c50db1e1eba227f3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifeograph/package.nix | 36 ++++++++++++++------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index c44d85c96452..7e26c1ddfbca 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -1,26 +1,27 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchgit,
   pkg-config,
   meson,
   ninja,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   enchant,
-  gtkmm3,
+  gtkmm4,
   libchamplain,
   libgcrypt,
   shared-mime-info,
+  libshumate,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lifeograph";
-  version = "2.0.3";
+  version = "3.0.1";
 
   src = fetchgit {
     url = "https://git.launchpad.net/lifeograph";
-    rev = "v${version}";
-    hash = "sha256-RotbTdTtpwXmo+UKOyp93IAC6CCstv++KtnX2doN+nM=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-tcq1A1P8sJ57Tr2MLxsFIru+VJdORuvPBq6fMgBmuY0=";
   };
 
   nativeBuildInputs = [
@@ -28,27 +29,28 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     shared-mime-info # for update-mime-database
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     libgcrypt
     enchant
-    gtkmm3
+    gtkmm4
     libchamplain
+    libshumate
   ];
 
   postInstall = ''
     substituteInPlace $out/share/applications/net.sourceforge.Lifeograph.desktop \
-      --replace "Exec=" "Exec=$out/bin/"
+      --replace-fail "Exec=" "Exec=$out/bin/"
   '';
 
-  meta = with lib; {
-    homepage = "https://lifeograph.sourceforge.net/wiki/Main_Page";
-    description = "Lifeograph is an off-line and private journal and note taking application";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
+  meta = {
+    homepage = "https://lifeograph.sourceforge.net/doku.php?id=start";
+    description = "Off-line and private journal and note taking application";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ emaryn ];
     mainProgram = "lifeograph";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
