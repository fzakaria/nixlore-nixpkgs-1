From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/67] Avoid top-level `with ...;` in pkgs/development/tools/misc/ctags/wrapped.nix
Date: Tue, 19 Mar 2024 23:08:05 +0000
Message-ID: <297289.patch.11aeb6e3b042@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/11aeb6e3b0424cf4c40579b1ec8ab10d73c5f37f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ctags/wrapped.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/ctags/wrapped.nix b/pkgs/development/tools/misc/ctags/wrapped.nix
index 2bc3aa5ecf4f..adf09ae53348 100644
--- a/pkgs/development/tools/misc/ctags/wrapped.nix
+++ b/pkgs/development/tools/misc/ctags/wrapped.nix
@@ -1,6 +1,13 @@
 { pkgs, ctags }:
 
-with pkgs.lib;
+let
+  inherit (pkgs.lib)
+    concatLists
+    concatStringsSep
+    escapeShellArg
+    makeOverridable
+    ;
+in
 
 # define some ctags wrappers adding support for some not that common languages
 # customization:
