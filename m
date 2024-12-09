From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperv-daemons: remove python2
Date: Mon, 09 Dec 2024 12:27:19 +0000
Message-ID: <363553.patch.facb0551a47f@nixpkgs.nixlore.dev>
In-Reply-To: <363553@nixpkgs.nixlore.dev>
References: <363553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363553/commits/facb0551a47fe38b26c52aea8865081895c2c86e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hyperv-daemons/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/hyperv-daemons/default.nix b/pkgs/os-specific/linux/hyperv-daemons/default.nix
index 5539e605ca0e..ca4174696602 100644
--- a/pkgs/os-specific/linux/hyperv-daemons/default.nix
+++ b/pkgs/os-specific/linux/hyperv-daemons/default.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  python2,
   python3,
   kernel,
   makeWrapper,
@@ -20,7 +19,7 @@ let
     inherit (kernel) src version;
 
     nativeBuildInputs = [ makeWrapper ];
-    buildInputs = [ (if lib.versionOlder version "4.19" then python2 else python3) ];
+    buildInputs = [ python3 ];
 
     # as of 4.9 compilation will fail due to -Werror=format-security
     hardeningDisable = [ "format" ];
