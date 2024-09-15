From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.pkg-config: extend current Nixpkgs configuration
Date: Sun, 15 Sep 2024 17:29:43 +0000
Message-ID: <342112.patch.8d6e1018936c@nixpkgs.nixlore.dev>
In-Reply-To: <342112@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112/commits/8d6e1018936c4f9f7cd322a6dd08bef6a26d0435
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was enabling aliases on ofborg.
---
 pkgs/top-level/pkg-config/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/pkg-config/tests.nix b/pkgs/top-level/pkg-config/tests.nix
index 786e2ecc534b..dbf766a0cf26 100644
--- a/pkgs/top-level/pkg-config/tests.nix
+++ b/pkgs/top-level/pkg-config/tests.nix
@@ -1,6 +1,6 @@
 # cd nixpkgs
 # nix-build -A tests.pkg-config
-{ lib, stdenv, ... }:
+{ lib, config, stdenv, ... }:
 
 let
   # defaultPkgConfigPackages test needs a Nixpkgs with allowUnsupportedPlatform
@@ -10,7 +10,7 @@ let
   allPkgs = import ../default.nix {
     system = stdenv.hostPlatform.system;
     localSystem = stdenv.buildPlatform.system;
-    config = {
+    config = config // {
       allowUnsupportedSystem = true;
     };
     overlays = [];
