From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia_x11.fabricmanager: use fabricmanagerVersion
Date: Wed, 02 Jul 2025 18:09:56 +0000
Message-ID: <421871.patch.cd77642de1f5@nixpkgs.nixlore.dev>
In-Reply-To: <421871@nixpkgs.nixlore.dev>
References: <421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421871/commits/cd77642de1f50d19f5642e23b94c95c0ee7683c8
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like fabricmanagerVersion was unused since introduction.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 2 +-
 pkgs/os-specific/linux/nvidia-x11/generic.nix       | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index cc11ad9d745e..9880425393dd 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -12,7 +12,7 @@ nvidia_x11: sha256:
 let
   sys = lib.concatStringsSep "-" (lib.reverseList (lib.splitString "-" stdenv.system));
   bsys = builtins.replaceStrings [ "_" ] [ "-" ] sys;
-  fmver = nvidia_x11.version;
+  fmver = nvidia_x11.fabricmanagerVersion;
   ldd = (lib.getBin glibc) + "/bin/ldd";
 in
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index eebfe4097e17..baed507561fc 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -10,7 +10,7 @@
   persistencedSha256 ? null,
   persistencedVersion ? null,
   fabricmanagerSha256 ? null,
-  fabricmanagerVersion ? version,
+  fabricmanagerVersion ? null,
   useGLVND ? true,
   useProfiles ? true,
   preferGtk2 ? false,
@@ -313,6 +313,8 @@ stdenv.mkDerivation (finalAttrs: {
       settingsVersion = if settingsVersion != null then settingsVersion else finalAttrs.version;
       persistencedVersion =
         if persistencedVersion != null then persistencedVersion else finalAttrs.version;
+      fabricmanagerVersion =
+        if fabricmanagerVersion != null then fabricmanagerVersion else finalAttrs.version;
       compressFirmware = false;
       ibtSupport = ibtSupport || (lib.versionAtLeast version "530");
     }
