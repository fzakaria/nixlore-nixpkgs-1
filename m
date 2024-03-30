From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsb-release: avoid `substituteAll`
Date: Sat, 30 Mar 2024 21:06:03 +0000
Message-ID: <300322.patch.89f8cdb62229@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322/commits/89f8cdb62229845d11a4bd3a398c45731f16e727
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lsb-release/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/lsb-release/default.nix b/pkgs/os-specific/linux/lsb-release/default.nix
index f79c6527539a..831fbc70f2e2 100644
--- a/pkgs/os-specific/linux/lsb-release/default.nix
+++ b/pkgs/os-specific/linux/lsb-release/default.nix
@@ -1,8 +1,11 @@
-{ substituteAll, lib
-, coreutils, getopt
+{ lib
+, substitute
+, coreutils
+, getopt
+, runtimeShell
 }:
 
-substituteAll {
+substitute {
   name = "lsb_release";
 
   src = ./lsb_release.sh;
@@ -10,7 +13,11 @@ substituteAll {
   dir = "bin";
   isExecutable = true;
 
-  inherit coreutils getopt;
+  substitutions = [
+    "--subst-var-by" "coreutils" coreutils
+    "--subst-var-by" "getopt" getopt
+    "--subst-var-by" "shell" runtimeShell
+  ];
 
   meta = with lib; {
     description = "Prints certain LSB (Linux Standard Base) and Distribution information";
