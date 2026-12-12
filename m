From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] njam: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:43 +0000
Message-ID: <601254.patch.2c591191519d@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/2c591191519d9f1569c28c5ebdadd02a44eb51e0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nj/njam/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/nj/njam/package.nix b/pkgs/by-name/nj/njam/package.nix
index 5e858b0dc690..d9161923ab0f 100644
--- a/pkgs/by-name/nj/njam/package.nix
+++ b/pkgs/by-name/nj/njam/package.nix
@@ -17,10 +17,19 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ysvqw017xkvddj957pdfmbmji7qi20nyr7f0zxvcvm6c7d3cc7s";
   };
 
+  postPatch = ''
+    # Configure runs sdl-config by name
+    substituteInPlace configure \
+      --replace-fail '`sdl-config' '`${lib.getExe' (lib.getDev SDL) "sdl-config"}'
+  '';
+
   preBuild = ''
     rm src/*.o
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
     SDL_image
@@ -28,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_net
   ];
 
+  # Skip the PATH check for sdl-config, which postPatch calls by full path
+  configureFlags = [ "ac_cv_prog_SDL_CONFIG=yes" ];
+
   hardeningDisable = [ "format" ];
 
   patches = [ ./logfile.patch ];
