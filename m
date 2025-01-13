From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mount-zip: 1.0.15 -> 1.6
Date: Mon, 13 Jan 2025 02:17:46 +0000
Message-ID: <373348.patch.9339f7a20fa3@nixpkgs.nixlore.dev>
In-Reply-To: <373348@nixpkgs.nixlore.dev>
References: <373348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373348/commits/9339f7a20fa3cd97b3a40c65e4e825e47cd6f188
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mount-zip/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mount-zip/package.nix b/pkgs/by-name/mo/mount-zip/package.nix
index 734f02bf410f..b40691e82e3e 100644
--- a/pkgs/by-name/mo/mount-zip/package.nix
+++ b/pkgs/by-name/mo/mount-zip/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mount-zip";
-  version = "1.0.15";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "mount-zip";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7S+mZ6jejD9wCqFYfJ0mE2jCKt77S64LEAgAIV2DPqA=";
+    hash = "sha256-akiZwuwrsj+62TmZEJamlvQ1rSyFA4hrH0TcZ8T97z4=";
   };
 
   strictDeps = true;
@@ -35,22 +35,23 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
   ];
 
-  makeFlags = [ "prefix=$(out)" ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     description = "FUSE file system for ZIP archives";
     homepage = "https://github.com/google/mount-zip";
+    changelog = "https://github.com/google/mount-zip/releases/tag/v${finalAttrs.version}";
     longDescription = ''
       mount-zip is a tool allowing to open, explore and extract ZIP archives.
 
       This project is a fork of fuse-zip.
     '';
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
       arti5an
       progrm_jarvis
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "mount-zip";
   };
 })
