From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktailctl: 0.16.1 -> 0.16.2
Date: Tue, 25 Jun 2024 09:24:50 +0000
Message-ID: <322348.patch.281207e8e26f@nixpkgs.nixlore.dev>
In-Reply-To: <322348@nixpkgs.nixlore.dev>
References: <322348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322348/commits/281207e8e26f039ab308380b18f9692f138a5e12
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/f-koehler/KTailctl/releases/tag/v0.16.2
---
 pkgs/applications/networking/ktailctl/default.nix        | 9 ++-------
 .../networking/ktailctl/install-missing-libraries.diff   | 9 ---------
 2 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/applications/networking/ktailctl/install-missing-libraries.diff

diff --git a/pkgs/applications/networking/ktailctl/default.nix b/pkgs/applications/networking/ktailctl/default.nix
index 0536fa2fdea6..b9cd8e47d938 100644
--- a/pkgs/applications/networking/ktailctl/default.nix
+++ b/pkgs/applications/networking/ktailctl/default.nix
@@ -23,13 +23,13 @@
 }:
 
 let
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "f-koehler";
     repo = "KTailctl";
     rev = "v${version}";
-    hash = "sha256-rMvFwWTrYWZUAMWd6H/SXE26q5ASjwsa8bD1tFC6yBI=";
+    hash = "sha256-rnuh0+i6W9ipSM61MXd9dTlIkdGUHMjtvElW/4S2YCg=";
   };
 
   goDeps = (buildGoModule {
@@ -43,11 +43,6 @@ stdenv.mkDerivation {
   pname = "ktailctl";
   inherit version src;
 
-  patches = [
-    # Install libktailctl_config.so https://github.com/f-koehler/KTailctl/pull/212
-    ./install-missing-libraries.diff
-  ];
-
   postPatch = ''
     cp -r --reflink=auto ${goDeps} src/wrapper/vendor
   '';
diff --git a/pkgs/applications/networking/ktailctl/install-missing-libraries.diff b/pkgs/applications/networking/ktailctl/install-missing-libraries.diff
deleted file mode 100644
index 6153199a6663..000000000000
--- a/pkgs/applications/networking/ktailctl/install-missing-libraries.diff
+++ /dev/null
@@ -1,9 +0,0 @@
-diff --git a/src/config/CMakeLists.txt b/src/config/CMakeLists.txt
-index ed0a64a..970e509 100644
---- a/src/config/CMakeLists.txt
-+++ b/src/config/CMakeLists.txt
-@@ -7,3 +7,4 @@ target_link_libraries(ktailctl_config
-     KF6::ConfigGui
-     ktailctl_wrapper
- )
-+install(TARGETS ktailctl_config)
