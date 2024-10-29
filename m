From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] darwin.patch_cmds: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:26:02 +0000
Message-ID: <352129.patch.da2128cb405f@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/da2128cb405f9f517e68a36973f4a92b08de35fb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/patch_cmds/meson.build.in  | 4 ----
 .../darwin/apple-source-releases/patch_cmds/package.nix     | 6 +-----
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/meson.build.in
index 731c60420a12..9d657d702b7d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/meson.build.in
@@ -8,7 +8,6 @@ project('patch_cmds', 'c', version : '@version@')
 # Dependencies
 cc = meson.get_compiler('c')
 
-libbsd = dependency('libbsd-overlay', required : false)
 libutil = cc.find_library('util')
 
 
@@ -30,7 +29,6 @@ install_man('cmp/cmp.1')
 
 executable(
     'diff',
-    dependencies : [ libbsd ],
     include_directories : 'diff',
     install : true,
     sources : [
@@ -79,7 +77,6 @@ install_man('diffstat/diffstat.1')
 
 executable(
     'patch',
-    dependencies : [ libbsd ],
     include_directories : 'patch',
     install : true,
     sources : [
@@ -96,7 +93,6 @@ install_man('patch/patch.1')
 
 executable(
     'sdiff',
-    dependencies : [ libbsd ],
     include_directories : 'sdiff',
     install : true,
     sources : [
diff --git a/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/package.nix
index 8f1f213ae5c4..86eaba2136e5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/patch_cmds/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   apple-sdk,
-  libbsd,
   libutil,
   mkAppleDerivation,
   pkg-config,
@@ -19,10 +18,7 @@ mkAppleDerivation {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs =
-    [ libutil ]
-    # diff, patch, and sdiff need `strtonum`, which requires the 11.0 SDK.
-    ++ lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "11.0") [ libbsd ];
+  buildInputs = [ libutil ];
 
   meta = {
     description = "BSD patch commands for Darwin";
