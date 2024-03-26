From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] Avoid top-level `with ...;` in pkgs/tools/misc/woeusb-ng/default.nix
Date: Tue, 26 Mar 2024 19:01:15 +0000
Message-ID: <299278.patch.2afaefa33ba1@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/2afaefa33ba1de0381377b427894458a4fff2062
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/woeusb-ng/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
index 821eb73a4a89..4ae11b93f2c3 100644
--- a/pkgs/tools/misc/woeusb-ng/default.nix
+++ b/pkgs/tools/misc/woeusb-ng/default.nix
@@ -7,7 +7,14 @@
 , grub2
 }:
 
-with python3Packages;
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    six
+    termcolor
+    wxpython
+    ;
+in
 
 buildPythonApplication rec {
   pname = "woeusb-ng";
