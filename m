From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] monado: port vulkan headers bump compat fix
Date: Wed, 21 May 2025 16:47:36 +0000
Message-ID: <409481.patch.362ee73979a8@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/362ee73979a8cccd4c10409a1005b00397feabaa
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a026c010cdc0923c45e8b909e0bdcdfcfb1256c4)
---
 pkgs/by-name/mo/monado/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 989de9580709..108f0cbbf246 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch2,
   writeText,
   bluez,
   cjson,
@@ -75,6 +76,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VxTxvw+ftqlh3qF5qWxpK1OJsRowkRXu0xEH2bDckUA=";
   };
 
+  patches = [
+    # Remove with v26
+    (fetchpatch2 {
+      url = "https://gitlab.freedesktop.org/monado/monado/-/commit/2a6932d46dad9aa957205e8a47ec2baa33041076.patch";
+      hash = "sha256-CZMbGgx7mEDcjcoRJHDZ5P6BecFW8CB4fpzxQ9bpAvE=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     doxygen
