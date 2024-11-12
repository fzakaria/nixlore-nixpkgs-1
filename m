From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] killerbee: fix build
Date: Tue, 12 Nov 2024 12:58:44 +0000
Message-ID: <355417.patch.a32a7848bc97@nixpkgs.nixlore.dev>
In-Reply-To: <355417@nixpkgs.nixlore.dev>
References: <355417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355417/commits/a32a7848bc973eafbfd5c5abebea3d35e8cdaa45
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killerbee/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/killerbee/package.nix b/pkgs/by-name/ki/killerbee/package.nix
index 040aa252e847..28f9bf1e9ddd 100644
--- a/pkgs/by-name/ki/killerbee/package.nix
+++ b/pkgs/by-name/ki/killerbee/package.nix
@@ -28,14 +28,18 @@ python3.pkgs.buildPythonApplication rec {
     scapy
   ];
 
+  preBuild = ''
+    export HOME=$(mktemp -d)
+  '';
+
   pythonImportsCheck = [ "killerbee" ];
 
-  meta = with lib; {
+  meta = {
     description = "IEEE 802.15.4/ZigBee Security Research Toolkit";
     homepage = "https://github.com/riverloopsec/killerbee";
     changelog = "https://github.com/riverloopsec/killerbee/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fab ];
-    platforms = platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    platforms = lib.platforms.linux;
   };
 }
