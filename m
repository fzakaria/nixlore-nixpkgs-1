From: "dagadtwok" <41807270+dagadtwok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pyroveil: Fixed formatting again
Date: Thu, 13 Mar 2025 20:55:12 +0000
Message-ID: <389645.patch.68ce2d7cc687@nixpkgs.nixlore.dev>
In-Reply-To: <389645@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645/commits/68ce2d7cc6873443208d2a01e6c7f26207620e1a
X-GitHub-Login: dagadtwok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/pyroveil/default.nix | 50 ++++++++++++++++++---------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
index f6288b4fa3b0..ef0cf175734c 100644
--- a/pkgs/tools/games/pyroveil/default.nix
+++ b/pkgs/tools/games/pyroveil/default.nix
@@ -1,24 +1,41 @@
-{ stdenv, cmake, lib, ninja, gcc, git, python311, fetchFromGitHub }:
+{
+  stdenv,
+  cmake,
+  lib,
+  ninja,
+  gcc,
+  git,
+  python311,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation {
   pname = "Pyroveil";
   # I don't see a version specification anywhere, only in json files.
   version = "2.0.0";
-  src = (fetchFromGitHub {
-    owner = "HansKristian-Work";
-    repo = "pyroveil";
-    rev = "7fde4d6d0ebc664f33ebc6a42d8c2975bf353bfe";
-    sha256 = "sha256-sKvqcmQsbK8YuCdN2+5NKmyE0Sc8iA45IpYnFRItqiU=";
-    fetchSubmodules = true;
-  }).overrideAttrs (oldAttrs: {
-    env = oldAttrs.env or { } // {
-      GIT_CONFIG_COUNT = 1;
-      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-      GIT_CONFIG_VALUE_0 = "git@github.com:";
-    };
-  });
+  src =
+    (fetchFromGitHub {
+      owner = "HansKristian-Work";
+      repo = "pyroveil";
+      rev = "7fde4d6d0ebc664f33ebc6a42d8c2975bf353bfe";
+      sha256 = "sha256-sKvqcmQsbK8YuCdN2+5NKmyE0Sc8iA45IpYnFRItqiU=";
+      fetchSubmodules = true;
+    }).overrideAttrs
+      (oldAttrs: {
+        env = oldAttrs.env or { } // {
+          GIT_CONFIG_COUNT = 1;
+          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+          GIT_CONFIG_VALUE_0 = "git@github.com:";
+        };
+      });
 
-  nativeBuildInputs = [ cmake ninja gcc git python311 ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    gcc
+    git
+    python311
+  ];
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
   postPatch = ''
@@ -27,8 +44,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description =
-      "Vulkan layer to replace shaders or roundtrip them to workaround driver bugs";
+    description = "Vulkan layer to replace shaders or roundtrip them to workaround driver bugs";
     license = lib.licenses.mit;
   };
 }
