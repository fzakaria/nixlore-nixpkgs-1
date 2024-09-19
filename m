From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libimobiledevice-glue: 1.3.0 -> 1.3.0-unstable-2024-06-16
Date: Thu, 19 Sep 2024 05:10:39 +0000
Message-ID: <342961.patch.d1d676f6aec8@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/d1d676f6aec88981ecf22ad6399f9adc6c728e9d
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libimobiledevice-glue/default.nix         | 46 ++++++++++---------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
index 13a2e83d0473..13d4ad5c3833 100644
--- a/pkgs/development/libraries/libimobiledevice-glue/default.nix
+++ b/pkgs/development/libraries/libimobiledevice-glue/default.nix
@@ -1,26 +1,30 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, libplist
-, nix-update-script
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
 
-stdenv.mkDerivation rec {
+  libplist,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "libimobiledevice-glue";
-  version = "1.3.0";
+  version = "1.3.0-unstable-2024-06-16";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = version;
+    repo = "libimobiledevice-glue";
+    rev = "362f7848ac89b74d9dd113b38b51ecb601f76094";
     hash = "sha256-+poCrn2YHeH8RQCfWDdnlmJB4Nf+unWUVwn7YwILHIs=";
   };
 
-  preAutoreconf = ''
-    export RELEASE_VERSION=${version}
-  '';
+  outputs = [
+    "out"
+    "dev"
+  ];
+  passthru.updateScript = unstableGitUpdater { };
 
   nativeBuildInputs = [
     autoreconfHook
@@ -31,15 +35,15 @@ stdenv.mkDerivation rec {
     libplist
   ];
 
-  outputs = [ "out" "dev" ];
-
-  passthru.updateScript = nix-update-script { };
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
     description = "Library with common code used by the libraries and tools around the libimobiledevice project";
-    license = licenses.lgpl21Plus;
+    license = licenses.lgpl21Only;
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = with maintainers; [ frontear ];
   };
-}
+})
