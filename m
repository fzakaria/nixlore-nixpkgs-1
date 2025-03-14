From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] svt-av1-psy: build against hdr10plus
Date: Fri, 14 Mar 2025 20:46:08 +0000
Message-ID: <389935.patch.b8b34f4fdf00@nixpkgs.nixlore.dev>
In-Reply-To: <389935@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935/commits/b8b34f4fdf0064147b37eca7cf66906ca619ec13
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 379337ee53d5..497ccadddd83 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -6,6 +6,7 @@
   nasm,
   cpuinfo,
   libdovi,
+  hdr10plus,
   unstableGitUpdater,
 }:
 
@@ -33,8 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         USE_EXTERNAL_CPUINFO = true;
         LIBDOVI_FOUND = true;
-        # enable when libhdr10plus is available
-        # LIBHDR10PLUS_RS_FOUND = true;
+        LIBHDR10PLUS_RS_FOUND = true;
       };
 
   nativeBuildInputs = [
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cpuinfo
     libdovi
+    hdr10plus
   ];
 
   passthru.updateScript = unstableGitUpdater {
