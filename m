From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stevenblack-blocklist: `stdenvNoCC`, `updateScript`
Date: Sat, 22 Jun 2024 02:52:17 +0000
Message-ID: <321649.patch.65c86d9d3380@nixpkgs.nixlore.dev>
In-Reply-To: <321649@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649/commits/65c86d9d3380a50e94e1439648e6ac2bff04d570
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stevenblack-blocklist/default.nix         | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/networking/stevenblack-blocklist/default.nix b/pkgs/tools/networking/stevenblack-blocklist/default.nix
index 07c6d33ac136..45496f67f8a6 100644
--- a/pkgs/tools/networking/stevenblack-blocklist/default.nix
+++ b/pkgs/tools/networking/stevenblack-blocklist/default.nix
@@ -1,15 +1,19 @@
-{ lib, fetchFromGitHub }:
-
-let
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "stevenblack-blocklist";
   version = "3.14.84";
-in
-fetchFromGitHub {
-  name = "stevenblack-blocklist-${version}";
 
-  owner = "StevenBlack";
-  repo = "hosts";
-  rev = version;
-  hash = "sha256-tahf6mdtmZofwMZfMsuDAqCR/V1qZt6vV+o6t4YTKG0=";
+  src = fetchFromGitHub {
+    owner = "StevenBlack";
+    repo = "hosts";
+    rev = finalAttrs.version;
+    hash = "sha256-tahf6mdtmZofwMZfMsuDAqCR/V1qZt6vV+o6t4YTKG0=";
+  };
 
   meta = with lib; {
     description = "Unified hosts file with base extensions";
@@ -21,4 +25,4 @@ fetchFromGitHub {
       frontear
     ];
   };
-}
+})
