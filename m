From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cairosvg: normalize pname
Date: Mon, 11 Mar 2024 21:11:57 +0000
Message-ID: <295122.patch.93386f29c5cc@nixpkgs.nixlore.dev>
In-Reply-To: <295122@nixpkgs.nixlore.dev>
References: <295122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295122/commits/93386f29c5cc7b1efe9c2b88e6ab9ec7a5cb6197
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cairosvg/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index 46c556818ee1..16ec58412606 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -11,12 +11,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "CairoSVG";
+  pname = "cairosvg";
   version = "2.7.0";
   disabled = !isPy3k;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "CairoSVG";
+    inherit version;
     hash = "sha256-rE3HwdOLOhVxfbJjOjo4MBLgvmZMcnyRFjfmr2pJKTw=";
   };
 
