From: "willow" <52585984+Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.pure: temporarily remove broken checks
Date: Tue, 25 Mar 2025 19:23:34 +0000
Message-ID: <393174.patch.cde294461348@nixpkgs.nixlore.dev>
In-Reply-To: <393174@nixpkgs.nixlore.dev>
References: <393174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393174/commits/cde2944613484e0ff92a21164e28d1dccca7aa6b
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pure.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index c5a288b8f027..56c7577dbb8e 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -2,8 +2,10 @@
   lib,
   buildFishPlugin,
   fetchFromGitHub,
-  git,
-  fishtape_3,
+
+# Disabled because of broken tests
+# git,
+# fishtape_3,
 }:
 
 buildFishPlugin rec {
@@ -17,14 +19,15 @@ buildFishPlugin rec {
     hash = "sha256-8zxqPU9N5XGbKc0b3bZYkQ3yH64qcbakMsHIpHZSne4=";
   };
 
-  nativeCheckInputs = [ git ];
-  checkPlugins = [ fishtape_3 ];
-  checkPhase = ''
-    rm tests/pure_tools_installer.test.fish
-    rm tests/_pure_uninstall.test.fish
-
-    fishtape tests/*.test.fish
-  '';
+  # Checks disabled because broken upstream https://github.com/pure-fish/pure/issues/360
+  # nativeCheckInputs = [ git ];
+  # checkPlugins = [ fishtape_3 ];
+  # checkPhase = ''
+  #   rm tests/pure_tools_installer.test.fish
+  #   rm tests/_pure_uninstall.test.fish
+  #
+  #   fishtape tests/*.test.fish
+  # '';
 
   meta = {
     description = "Pretty, minimal and fast Fish prompt, ported from zsh";
