From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cbconvert: use versionCheckHook
Date: Sun, 01 Dec 2024 20:26:17 +0000
Message-ID: <360862.patch.ab4ab7b35cbb@nixpkgs.nixlore.dev>
In-Reply-To: <360862@nixpkgs.nixlore.dev>
References: <360862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360862/commits/ab4ab7b35cbb208537b8b3f3c092cfefa0788472
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbconvert/gui.nix     | 12 ++++--------
 pkgs/by-name/cb/cbconvert/package.nix | 11 +++++------
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
index 8c0c0fba4039..a4e2d9567e94 100644
--- a/pkgs/by-name/cb/cbconvert/gui.nix
+++ b/pkgs/by-name/cb/cbconvert/gui.nix
@@ -1,10 +1,9 @@
 {
   buildGoModule,
   cbconvert,
-  cbconvert-gui,
   gtk3,
   pkg-config,
-  testers,
+  versionCheckHook,
   wrapGAppsHook3,
 }:
 
@@ -40,12 +39,9 @@ buildGoModule rec {
     install -D --mode=0644 --target-directory=$out/share/thumbnailers dist/linux/io.github.gen2brain.cbconvert.thumbnailer
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = cbconvert-gui;
-      command = "cbconvert-gui version";
-    };
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
 
   meta = cbconvert.meta // {
     mainProgram = "cbconvert-gui";
diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
index 43af077e79c2..1b0c195df670 100644
--- a/pkgs/by-name/cb/cbconvert/package.nix
+++ b/pkgs/by-name/cb/cbconvert/package.nix
@@ -2,13 +2,12 @@
   buildGoModule,
   bzip2,
   callPackage,
-  cbconvert,
   fetchFromGitHub,
   lib,
   libunarr,
   mupdf-headless,
   nix-update-script,
-  testers,
+  versionCheckHook,
   zlib,
 }:
 
@@ -42,13 +41,13 @@ buildGoModule rec {
     zlib
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   passthru = {
     gui = callPackage ./gui.nix { };
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = cbconvert;
-      command = "cbconvert version";
-    };
   };
 
   meta = {
