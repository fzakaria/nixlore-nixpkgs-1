From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11: fix overriding libsOnly to true
Date: Fri, 12 Jan 2024 12:13:04 +0000
Message-ID: <280484.patch.e38c4e76f26b@nixpkgs.nixlore.dev>
In-Reply-To: <280484@nixpkgs.nixlore.dev>
References: <280484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280484/commits/e38c4e76f26bd5ccd02524e8dda016cb85dd5c80
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsOnly` is overrideable in nvidia-x11, but since `useSettings` is
not, overriding with `libsOnly = true;` will be met with an assertion
error.

nvidiaPackages' lib32 member already does this, but we never saw the
assertion because `lib32` was not normally referenced.
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index c60098ab899d..c248a6726a66 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -58,7 +58,6 @@
 
 with lib;
 
-assert useSettings -> !libsOnly;
 assert !libsOnly -> kernel != null;
 assert versionOlder version "391" -> sha256_32bit != null;
 assert useSettings -> settingsSha256 != null;
@@ -204,7 +203,7 @@ let
           })
           openSha256;
         settings =
-          if useSettings then
+          if useSettings && !libsOnly then
             (if settings32Bit then pkgsi686Linux.callPackage else callPackage) (import ./settings.nix self settingsSha256)
               {
                 withGtk2 = preferGtk2;
