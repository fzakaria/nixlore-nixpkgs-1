From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] python312Packages.zodbpickle: fix licenses
Date: Mon, 30 Dec 2024 09:23:02 +0000
Message-ID: <369331.patch.b2ce0ba3816e@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/b2ce0ba3816ee25ed24c3e9858a1975c53063848
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zodbpickle/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zodbpickle/default.nix b/pkgs/development/python-modules/zodbpickle/default.nix
index 6b0b0a97b584..da54bd6065d3 100644
--- a/pkgs/development/python-modules/zodbpickle/default.nix
+++ b/pkgs/development/python-modules/zodbpickle/default.nix
@@ -38,11 +38,14 @@ buildPythonPackage rec {
     "test_loads"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Fork of Python's pickle module to work with ZODB";
     homepage = "https://github.com/zopefoundation/zodbpickle";
     changelog = "https://github.com/zopefoundation/zodbpickle/blob/${version}/CHANGES.rst";
-    license = licenses.asl20;
+    license = with lib.licenses; [
+      psfl
+      zpl21
+    ];
     maintainers = [ ];
   };
 }
