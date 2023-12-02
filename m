From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] libnvidia-container: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:13 +0000
Message-ID: <271568.patch.a390cc16ea5c@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/a390cc16ea5c72624acf9e1f08dfaee1791fe5b6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, make the entries in `pkgs/top-level/all-packages.nix` more regular.

See nixos/nixpkgs#271473.
---
 .../virtualization/libnvidia-container/default.nix   | 12 ++++++------
 pkgs/top-level/all-packages.nix                      |  5 +++--
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
index 6cbed6f41f60..cf1cae7c1cf5 100644
--- a/pkgs/applications/virtualization/libnvidia-container/default.nix
+++ b/pkgs/applications/virtualization/libnvidia-container/default.nix
@@ -1,17 +1,17 @@
 { stdenv
 , lib
 , addOpenGLRunpath
+, elfutils
 , fetchFromGitHub
-, pkg-config
-, libelf
+, go
 , libcap
 , libseccomp
-, rpcsvc-proto
 , libtirpc
 , makeWrapper
-, substituteAll
+, pkg-config
 , removeReferencesTo
-, go
+, rpcsvc-proto
+, substituteAll
 }:
 let
   modprobeVersion = "495.44";
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config go rpcsvc-proto makeWrapper removeReferencesTo ];
 
-  buildInputs = [ libelf libcap libseccomp libtirpc ];
+  buildInputs = [ elfutils libcap libseccomp libtirpc ];
 
   makeFlags = [
     "WITH_LIBELF=yes"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 630f228b0eed..3aea3b9605ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5855,6 +5855,8 @@ with pkgs;
 
   libnvme = callPackage ../os-specific/linux/libnvme { };
 
+  libnvidia-container = callPackage ../applications/virtualization/libnvidia-container { };
+
   librenms = callPackage ../servers/monitoring/librenms { };
 
   libxnd = callPackage ../development/libraries/libxnd { };
@@ -24192,9 +24194,8 @@ with pkgs;
   mkNvidiaContainerPkg = { name, containerRuntimePath, configTemplate, additionalPaths ? [] }:
     let
       nvidia-container-toolkit = callPackage ../applications/virtualization/nvidia-container-toolkit {
-        inherit containerRuntimePath configTemplate libnvidia-container;
+        inherit containerRuntimePath configTemplate;
       };
-      libnvidia-container =(callPackage ../applications/virtualization/libnvidia-container { });
     in symlinkJoin {
       inherit name;
       paths = [
