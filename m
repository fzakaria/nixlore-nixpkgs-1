From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aws-workspaces: 2024.8.5191 jbigkit PR was merged
Date: Mon, 07 Apr 2025 17:05:31 +0000
Message-ID: <396863.patch.8429602d1904@nixpkgs.nixlore.dev>
In-Reply-To: <396863@nixpkgs.nixlore.dev>
References: <396863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396863/commits/8429602d1904f8203ba198c845b66c7b71590617
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/345659
---
 pkgs/by-name/aw/aws-workspaces/package.nix | 49 +---------------------
 1 file changed, 1 insertion(+), 48 deletions(-)

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index f900911436d9..e50fee7b20c8 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -46,53 +46,6 @@
 }:
 
 let
-  # To remove when https://github.com/NixOS/nixpkgs/pull/345659 has landed
-  custom_jbigkit = jbigkit.overrideAttrs (oldAttrs: {
-    patches = oldAttrs.patches ++ [
-      (fetchpatch {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-shared_lib.patch";
-        hash = "sha256-+efeeKg3FJ/TjSOj58kD+DwnaCm3zhGzKLfUes/d5rg=";
-      })
-      (fetchpatch {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-ldflags.patch";
-        hash = "sha256-ik3NifyuhDHnIMTrNLAKInPgu2F5u6Gvk9daqrn8ZhY=";
-      })
-      # Archlinux patch: update coverity
-      (fetchpatch {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-coverity.patch";
-        hash = "sha256-APm9A2f4sMufuY3cnL9HOcSCa9ov3pyzgQTTKLd49/E=";
-      })
-      # Archlinux patch: fix build warnings
-      (fetchpatch {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/jbigkit/-/raw/main/jbigkit-2.1-build_warnings.patch";
-        hash = "sha256-lDEJ1bvZ+zR7K4CiTq+aXJ8PGjILE3W13kznLLlGOOg=";
-      })
-    ];
-
-    makeFlags = [
-      "AR=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
-      "CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
-      "DESTDIR=${placeholder "out"}"
-      "RANLIB=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      install -vDm 644 libjbig/*.h -t "$out/include/"
-      install -vDm 755 pbmtools/{jbgtopbm{,85},pbmtojbg{,85}} -t "$out/bin/"
-      install -vDm 644 pbmtools/*.1* -t "$out/share/man/man1/"
-
-      install -vDm 755 libjbig/*.so.* -t "$out/lib/"
-      for lib in libjbig.so libjbig85.so; do
-        ln -sv "$lib.${oldAttrs.version}" "$out/lib/$lib"
-        ln -sv "$out/lib/$lib.${oldAttrs.version}" "$out/lib/$lib.0"
-      done
-
-      runHook postInstall
-    '';
-  });
-
   # Source: https://github.com/jthomaschewski/pkgbuilds/pull/3
   # Credits to https://github.com/rwolfson
   custom_lsb_release = writeShellApplication {
@@ -141,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     atk
     cairo
     curl
-    custom_jbigkit
+    jbigkit
     ffmpeg_6.lib
     gdk-pixbuf
     glib
