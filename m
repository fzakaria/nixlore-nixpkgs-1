From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] syslinux: get Debian patches from Arch Linux as well
Date: Fri, 27 Dec 2024 02:26:29 +0000
Message-ID: <368469.patch.728ef7e277a3@nixpkgs.nixlore.dev>
In-Reply-To: <368469@nixpkgs.nixlore.dev>
References: <368469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368469/commits/728ef7e277a3eb58947f459263222d7a70f9e791
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslinux/package.nix | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index ed46e078d51c..9a170a4d0e4d 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -28,12 +28,6 @@ stdenv.mkDerivation {
 
   patches =
     let
-      fetchDebianPatch =
-        name: commit: hash:
-        fetchurl {
-          url = "https://salsa.debian.org/images-team/syslinux/raw/" + commit + "/debian/patches/" + name;
-          inherit name hash;
-        };
       archlinuxCommit = "db7884ec80642781edeead3e3bbd883a15b9b3ce";
       fetchArchlinuxPatch =
         name: hash:
@@ -44,27 +38,21 @@ stdenv.mkDerivation {
     in
     [
       ./gcc10.patch
-      (fetchDebianPatch "0002-gfxboot-menu-label.patch" "fa1349f1"
-        "sha256-0f6QhM4lJmGflLige4n7AZTodL7vnyAvi5dIedd/Lho="
-      )
+      (fetchArchlinuxPatch "0002-gfxboot-menu-label.patch" "sha256-0f6QhM4lJmGflLige4n7AZTodL7vnyAvi5dIedd/Lho=")
       (fetchArchlinuxPatch "0005-gnu-efi-version-compatibility.patch" "sha256-hhCVnfbAFWj/R4yh60qsMB87ofW9RznarsByhl6L4tc=")
       (fetchArchlinuxPatch "0025-reproducible-build.patch" "sha256-mnb291pCSFvDNxY7o4BosJ94ib3BpOGRQIiY8Q3jZmI=")
-      (fetchDebianPatch
+      (fetchArchlinuxPatch
         # mbr.bin: too big (452 > 440)
         # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=906414
         "0016-strip-gnu-property.patch"
-        "7468ef0e38c43"
         "sha256-lW+E6THuXlTGvhly0f/D9NwYHhkiKHot2l+bz9Eaxp4="
       )
-      (fetchDebianPatch
+      (fetchArchlinuxPatch
         # mbr.bin: too big (452 > 440)
         "0017-single-load-segment.patch"
-        "012e1dd312eb"
         "sha256-C6VmdlTs1blMGUHH3OfOlFBZsfpwRn9vWodwqVn8+Cs="
       )
-      (fetchDebianPatch "0018-prevent-pow-optimization.patch" "26f0e7b2"
-        "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E="
-      )
+      (fetchArchlinuxPatch "0018-prevent-pow-optimization.patch" "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E=")
       # Fixes build with "modern" gnu-efi
       ./import-efisetjmp.patch
       # Upstream patch: https://www.syslinux.org/archives/2024-February/026903.html
