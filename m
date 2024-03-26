From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] Avoid top-level `with ...;` in pkgs/tools/misc/sonota/default.nix
Date: Tue, 26 Mar 2024 19:01:17 +0000
Message-ID: <299278.patch.a42dbb3a644a@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/a42dbb3a644a9506ba07420909012aa0ea32929a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sonota/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
index 5f341bbc98ee..be97c827dd11 100644
--- a/pkgs/tools/misc/sonota/default.nix
+++ b/pkgs/tools/misc/sonota/default.nix
@@ -3,9 +3,14 @@
 , coreSize    ? "1MB"    # size of the binary image to flash
 , coreSha256  ? "0pkb2nmml0blrfiqpc46xpjc2dw927i89k1lfyqx827wanhc704x" }:
 
-with python3Packages;
-
 let
+  inherit (python3Packages)
+    buildPythonApplication
+    httplib2
+    netifaces
+    tornado
+    ;
+
   core = fetchurl {
     url    = "https://github.com/xoseperez/espurna/releases/download/${coreVersion}/espurna-${coreVersion}-espurna-core-${coreSize}.bin";
     sha256 = coreSha256;
