From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] libmatroska: add updateScript
Date: Wed, 12 Jun 2024 04:21:50 +0000
Message-ID: <319214.patch.c8fbf33c873a@nixpkgs.nixlore.dev>
In-Reply-To: <319214@nixpkgs.nixlore.dev>
References: <319214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319214/commits/c8fbf33c873af6fdcea138fa4f013346eda5d0f4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmatroska/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index 0dbd5ccc2eda..8de6786dfa64 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   libebml,
+  nix-update-script,
   pkg-config,
   testers,
   validatePkgConfig,
@@ -38,6 +39,12 @@ stdenv.mkDerivation rec {
 
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules { package = libmatroska; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release-(.*)"
+      ];
+    };
   };
 
   meta = {
