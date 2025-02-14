From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widevine-cdm: fix eval outside unsupported platforms
Date: Fri, 14 Feb 2025 20:56:31 +0000
Message-ID: <382139.patch.db9bc910a059@nixpkgs.nixlore.dev>
In-Reply-To: <382139@nixpkgs.nixlore.dev>
References: <382139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382139/commits/db9bc910a059df8f7effbf1a59e4124c70d1daed
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
