From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] widevine-cdm: fix eval outside unsupported platforms
Date: Fri, 09 May 2025 19:24:44 +0000
Message-ID: <405692.patch.9e94e9b3be33@nixpkgs.nixlore.dev>
In-Reply-To: <405692@nixpkgs.nixlore.dev>
References: <405692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405692/commits/9e94e9b3be3358799a2ec70d14705c96b5b7dd8e
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db9bc910a059df8f7effbf1a59e4124c70d1daed)
---
 pkgs/by-name/wi/widevine-cdm/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
index f4e0d12fbe49..bae718940d20 100644
--- a/pkgs/by-name/wi/widevine-cdm/package.nix
+++ b/pkgs/by-name/wi/widevine-cdm/package.nix
@@ -1,3 +1,13 @@
-{ stdenv, callPackage }:
+{
+  lib,
+  stdenv,
+  callPackage,
+}:
 
-callPackage (./. + "/${stdenv.hostPlatform.system}.nix") { inherit stdenv; }
+let
+  targets = lib.genAttrs [
+    "aarch64-linux"
+    "x86_64-linux"
+  ] (name: ./. + "/${name}.nix");
+in
+callPackage (targets."${stdenv.hostPlatform.system}" or targets.x86_64-linux) { inherit stdenv; }
