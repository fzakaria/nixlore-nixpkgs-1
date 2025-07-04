From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbget: 25.0 -> 25.2
Date: Fri, 04 Jul 2025 18:52:26 +0000
Message-ID: <422483.patch.e04333cb3c45@nixpkgs.nixlore.dev>
In-Reply-To: <422483@nixpkgs.nixlore.dev>
References: <422483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422483/commits/e04333cb3c452d0a4c9a3e1beab5fdf6f515978d
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix            |  8 ++++----
 pkgs/by-name/nz/nzbget/remove-git-usage.patch | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index cdc87663cd6b..ea5cd7be3753 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -22,19 +22,19 @@ let
   par2TurboSrc = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "par2cmdline-turbo";
-    rev = "v1.2.0-nzbget-20250213"; # from cmake/par2-turbo.cmake
-    hash = "sha256-IHoSvW9bKxMRXbxd41A5268rpi7/+LRxC3HANHtawkQ=";
+    rev = "v1.3.0"; # from cmake/par2-turbo.cmake
+    hash = "sha256-tNzf//StwE1A5XcmYlKapoaq/dFqMikHsQg3lsyKFj4=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nzbget";
-  version = "25.0";
+  version = "25.2";
 
   src = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "nzbget";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PtmXirnaQH9viFWUdNEDwJ/pgQjm2N1Or13V4ozUUGI=";
+    hash = "sha256-eFI4zFTMHlAdqsYyg0scrko0mWhlGPDqMPXTH45GHvY=";
   };
 
   patches = [
diff --git a/pkgs/by-name/nz/nzbget/remove-git-usage.patch b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
index d91b74fdca0f..2ddf4eca14af 100644
--- a/pkgs/by-name/nz/nzbget/remove-git-usage.patch
+++ b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
@@ -1,4 +1,4 @@
-From 78c826e1f4ccee24652f5301b720f05866ec00c6 Mon Sep 17 00:00:00 2001
+From de94ddc6fa6ce4f84b658470842ed0450e932eb1 Mon Sep 17 00:00:00 2001
 From: Morgan Helton <mhelton@gmail.com>
 Date: Tue, 25 Feb 2025 20:36:19 -0600
 Subject: [PATCH] feat: use pre-fetched par2-turbo
@@ -8,10 +8,10 @@ Subject: [PATCH] feat: use pre-fetched par2-turbo
  1 file changed, 7 insertions(+), 12 deletions(-)
 
 diff --git a/cmake/par2-turbo.cmake b/cmake/par2-turbo.cmake
-index b0f2e70e..ff3389e0 100644
+index bb200067..e2d12f10 100644
 --- a/cmake/par2-turbo.cmake
 +++ b/cmake/par2-turbo.cmake
-@@ -39,18 +39,13 @@ if(CMAKE_SYSROOT)
+@@ -48,18 +48,13 @@ if(CMAKE_SYSROOT)
  	)
  endif()
  
@@ -19,7 +19,7 @@ index b0f2e70e..ff3389e0 100644
 -	par2-turbo
 -	PREFIX			par2-turbo
 -	GIT_REPOSITORY	https://github.com/nzbgetcom/par2cmdline-turbo.git
--	GIT_TAG			v1.2.0-nzbget-20250213
+-	GIT_TAG			v1.3.0
 -	TLS_VERIFY		TRUE
 -	GIT_SHALLOW		TRUE
 -	GIT_PROGRESS	TRUE
@@ -38,5 +38,5 @@ index b0f2e70e..ff3389e0 100644
  
  set(LIBS ${LIBS} ${PAR2_LIBS})
 -- 
-2.48.1
+2.49.0
 
