From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j4-menu-desktop: unstable-2023-09-12 -> r3.0
Date: Mon, 03 Jun 2024 02:44:45 +0000
Message-ID: <316787.patch.0494a2757e78@nixpkgs.nixlore.dev>
In-Reply-To: <316787@nixpkgs.nixlore.dev>
References: <316787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316787/commits/0494a2757e78efda2a51692a26c760ff38ce1b58
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/j4-dmenu-desktop/default.nix         | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/j4-dmenu-desktop/default.nix b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
index 6ad3bda77834..732474a69fbf 100644
--- a/pkgs/applications/misc/j4-dmenu-desktop/default.nix
+++ b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
@@ -1,22 +1,41 @@
-{ lib, stdenv, fetchFromGitHub, cmake, dmenu }:
-
+{
+  lib,
+  catch2_3,
+  cmake,
+  dmenu,
+  fetchFromGitHub,
+  fmt,
+  meson,
+  ninja,
+  pkg-config,
+  spdlog,
+  stdenv,
+}:
 stdenv.mkDerivation (finalAttrs: {
   pname = "j4-dmenu-desktop";
-  version = "unstable-2023-09-12";
+  version = "r3.0";
 
   src = fetchFromGitHub {
     owner = "enkore";
     repo = "j4-dmenu-desktop";
-    rev = "7e3fd045482a8ea70619e422975b52feabc75175";
-    hash = "sha256-8PmfzQkHlEdMbrcQO0bPruP3jaKEcr/17x0/Z7Jedh0=";
+    rev = finalAttrs.version;
+    hash = "sha256-/HlH7BIQvsczzXm8SFwSRKlt5kj38l3DYFJ655J1qas=";
   };
 
   postPatch = ''
     substituteInPlace src/main.cc \
-        --replace "dmenu -i" "${lib.getExe dmenu} -i"
+        --replace-fail "dmenu -i" "${lib.getExe dmenu} -i"
   '';
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    catch2_3
+    cmake
+    fmt
+    meson
+    ninja
+    pkg-config
+    spdlog
+  ];
 
   # tests are fetching an external git repository
   cmakeFlags = [
