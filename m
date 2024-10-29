From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] darwin.removefile: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:26:03 +0000
Message-ID: <352129.patch.94bc3e473a8b@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/94bc3e473a8bf61579908d5e00e1f6268b634709
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/removefile/meson.build.in      | 9 ---------
 .../darwin/apple-source-releases/removefile/package.nix  | 6 +-----
 2 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/removefile/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/removefile/meson.build.in
index 672a15a40b8e..ad3f05939d5b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/removefile/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/removefile/meson.build.in
@@ -14,15 +14,6 @@ library(
     'removefile',
     c_args : [
         '-D__DARWIN_NOW_CANCELABLE=1',
-        # Define these flags for the 10.12 SDK assuming that users on older systems can’t encounter dataless files.
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L520
-        '-DSF_DATALESS=0x40000000',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/resource.h#L598
-        '-DIOPOL_TYPE_VFS_MATERIALIZE_DATALESS_FILES=3',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/resource.h#L640
-        '-DIOPOL_MATERIALIZE_DATALESS_FILES_OFF=1',
-        # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/attr.h#L562
-        # '-DATTR_CMNEXT_LINKID=0x00000010',
     ],
     install : true,
     sources : [
diff --git a/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix b/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
index b5163b6b4d95..ab9f28605b5a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
@@ -1,15 +1,11 @@
 {
   apple-sdk,
-  apple-sdk_10_13,
-  apple-sdk_11,
   mkAppleDerivation,
   stdenvNoCC,
 }:
 
 let
-  # The 10.12 SDK doesn’t have the files needed in the same places or possibly at all.
-  # Just use the 11.x SDK to make things easier.
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "removefile-deps-private-headers";
