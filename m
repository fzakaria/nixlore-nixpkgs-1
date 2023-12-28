From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluez-tools: refactor
Date: Thu, 28 Dec 2023 12:49:48 +0000
Message-ID: <277322.patch.9944335ee24c@nixpkgs.nixlore.dev>
In-Reply-To: <277322@nixpkgs.nixlore.dev>
References: <277322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277322/commits/9944335ee24c8641c355fe5574619d18fca534b4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- lists in ASCIIbetical ordering
- finalAttrs design pattern
- set strictDeps to true
- set updater
- remove nested with
- set meta.mainProgram
- add AndersonTorres as maintainer
---
 pkgs/by-name/bl/bluez-tools/package.nix | 46 +++++++++++++++++--------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bl/bluez-tools/package.nix b/pkgs/by-name/bl/bluez-tools/package.nix
index 271daed01653..47d381a321d7 100644
--- a/pkgs/by-name/bl/bluez-tools/package.nix
+++ b/pkgs/by-name/bl/bluez-tools/package.nix
@@ -1,26 +1,44 @@
-{ lib, stdenv, autoreconfHook, readline
-, fetchFromGitHub, glib, pkg-config }:
+{ lib
+, stdenv
+, autoreconfHook
+, fetchFromGitHub
+, glib
+, pkg-config
+, readline
+, unstableGitUpdater
+}:
 
-stdenv.mkDerivation rec {
-  version = "unstable-2020-10-24";
+stdenv.mkDerivation (finalAttrs: {
   pname = "bluez-tools";
+  version = "unstable-2020-10-25";
 
   src = fetchFromGitHub {
     owner = "khvzak";
     repo = "bluez-tools";
     rev = "f65321736475429316f07ee94ec0deac8e46ec4a";
-    sha256 = "0xk39lz3hm8lcnb5fdbfz4ldbbq8gswg95vilzdwxzrglcr6xnqq";
+    hash = "sha256-GNtuMqMv/87bp3GX9Lh+CK/VKPluNVeWZRRVOD5NY3Y=";
   };
 
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
-  buildInputs = [ readline glib ];
+  buildInputs = [
+    glib
+    readline
+  ];
 
-  meta = with lib; {
-    description = "Command line bluetooth manager for Bluez5";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
+  strictDeps = true;
+
+  passthru.updateScript = unstableGitUpdater { };
 
-}
+  meta = {
+    homepage = "https://github.com/khvzak/bluez-tools";
+    description = "A set of tools to manage bluetooth devices for linux";
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "bt-agent";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
