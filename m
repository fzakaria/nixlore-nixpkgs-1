From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asd
Date: Wed, 13 Nov 2024 23:30:23 +0000
Message-ID: <355774.patch.a6eeaf111906@nixpkgs.nixlore.dev>
In-Reply-To: <355774@nixpkgs.nixlore.dev>
References: <355774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355774/commits/a6eeaf1119069629a62fb19df9d865ffbc7bc2a0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lanraragi/install.patch |   9 +-
 pkgs/by-name/la/lanraragi/package.nix   | 107 ++++++++++++++----------
 2 files changed, 66 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/la/lanraragi/install.patch b/pkgs/by-name/la/lanraragi/install.patch
index 42138483389a..3716be915ae2 100644
--- a/pkgs/by-name/la/lanraragi/install.patch
+++ b/pkgs/by-name/la/lanraragi/install.patch
@@ -1,5 +1,5 @@
 diff --git a/tools/install.pl b/tools/install.pl
-index f09218f..a63de58 100644
+index 9e155f0..a63de58 100644
 --- a/tools/install.pl
 +++ b/tools/install.pl
 @@ -9,6 +9,7 @@ use Config;
@@ -10,7 +10,7 @@ index f09218f..a63de58 100644
  
  #Vendor dependencies
  my @vendor_css = (
-@@ -90,32 +91,6 @@ if ( $ENV{HOMEBREW_FORMULA_PREFIX} ) {
+@@ -90,33 +91,6 @@ if ( $ENV{HOMEBREW_FORMULA_PREFIX} ) {
      $cpanopt = " -l " . $ENV{HOMEBREW_FORMULA_PREFIX} . "/libexec";
  }
  
@@ -20,6 +20,7 @@ index f09218f..a63de58 100644
 -IPC::Cmd->import('can_run');
 -require Config::AutoConf;
 -
+-
 -say("\r\nWill now check if all LRR software dependencies are met. \r\n");
 -
 -#Check for Redis
@@ -43,7 +44,7 @@ index f09218f..a63de58 100644
  #Check for PerlMagick
  say("Checking for ImageMagick/PerlMagick...");
  my $imgk;
-@@ -135,37 +110,11 @@ if ($@) {
+@@ -136,37 +110,11 @@ if ($@) {
      say("OK!");
  }
  
@@ -81,7 +82,7 @@ index f09218f..a63de58 100644
      make_path getcwd . "/public/css/vendor";
      make_path getcwd . "/public/css/webfonts";
      make_path getcwd . "/public/js/vendor";
-@@ -212,19 +161,3 @@ sub cp_node_module {
+@@ -213,19 +161,3 @@ sub cp_node_module {
  
  }
  
diff --git a/pkgs/by-name/la/lanraragi/package.nix b/pkgs/by-name/la/lanraragi/package.nix
index 6a039c0a3dc8..8b0a40627797 100644
--- a/pkgs/by-name/la/lanraragi/package.nix
+++ b/pkgs/by-name/la/lanraragi/package.nix
@@ -1,22 +1,24 @@
-{ lib
-, stdenv
-, buildNpmPackage
-, fetchFromGitHub
-, makeBinaryWrapper
-, perl
-, ghostscript
-, nixosTests
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  perl,
+  ghostscript,
+  nixosTests,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
   pname = "lanraragi";
-  version = "0.9.22";
+  version = "0.9.30";
 
   src = fetchFromGitHub {
     owner = "Difegue";
     repo = "LANraragi";
-    rev = "v.${version}";
-    hash = "sha256-4Yais1pkpwDUJ4e2yfgMERVm94S9+eFUotjVdMOwTNE=";
+    tag = "v.${version}";
+    hash = "sha256-qYmuGuGsEYFFitU55xBgKGjrJ3oL31mUr0OACSJQ/Jo=";
   };
 
   patches = [
@@ -27,41 +29,47 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-RAjZGuK0C6R22fVFq82GPQoD1HpRs3MYMluUAV5ZEc8=";
 
-  nativeBuildInputs = [ perl makeBinaryWrapper ];
-
-  buildInputs = with perl.pkgs; [
+  nativeBuildInputs = [
     perl
-    ImageMagick
-    locallib
-    Redis
-    Encode
-    ArchiveLibarchiveExtract
-    ArchiveLibarchivePeek
-    ListMoreUtils
-    NetDNSNative
-    SortNaturally
-    AuthenPassphrase
-    FileReadBackwards
-    URI
-    LogfileRotate
-    Mojolicious
-    MojoliciousPluginTemplateToolkit
-    MojoliciousPluginRenderFile
-    MojoliciousPluginStatus
-    IOSocketSocks
-    IOSocketSSL
-    CpanelJSONXS
-    Minion
-    MinionBackendRedis
-    ProcSimple
-    ParallelLoops
-    SysCpuAffinity
-    FileChangeNotify
-    ModulePluggable
-    TimeLocal
-    YAMLPP
-    StringSimilarity
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ LinuxInotify2 ];
+    makeBinaryWrapper
+  ];
+
+  buildInputs =
+    with perl.pkgs;
+    [
+      perl
+      ImageMagick
+      locallib
+      Redis
+      Encode
+      ArchiveLibarchiveExtract
+      ArchiveLibarchivePeek
+      ListMoreUtils
+      NetDNSNative
+      SortNaturally
+      AuthenPassphrase
+      FileReadBackwards
+      URI
+      LogfileRotate
+      Mojolicious
+      MojoliciousPluginTemplateToolkit
+      MojoliciousPluginRenderFile
+      MojoliciousPluginStatus
+      IOSocketSocks
+      IOSocketSSL
+      CpanelJSONXS
+      Minion
+      MinionBackendRedis
+      ProcSimple
+      ParallelLoops
+      SysCpuAffinity
+      FileChangeNotify
+      ModulePluggable
+      TimeLocal
+      YAMLPP
+      StringSimilarity
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ LinuxInotify2 ];
 
   buildPhase = ''
     runHook preBuild
@@ -115,8 +123,15 @@ buildNpmPackage rec {
 
   passthru.tests.module = nixosTests.lanraragi;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v\\.(.*)"
+    ];
+  };
+
   meta = {
-    changelog = "https://github.com/Difegue/LANraragi/releases/tag/${src.rev}";
+    changelog = "https://github.com/Difegue/LANraragi/releases/tag/${src.tag}";
     description = "Web application for archival and reading of manga/doujinshi";
     homepage = "https://github.com/Difegue/LANraragi";
     license = lib.licenses.mit;
