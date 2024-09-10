From: "Hugh Mandalidis" <mandalidis.hugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thrift-ls: change binary name to mimic upstream
Date: Tue, 10 Sep 2024 10:18:37 +0000
Message-ID: <340976.patch.3a238a1f8bb7@nixpkgs.nixlore.dev>
In-Reply-To: <340976@nixpkgs.nixlore.dev>
References: <340976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340976/commits/3a238a1f8bb71f819f073b546bc1f0e756fbe300
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift-ls/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
index b41880c6a97d..9eba51c0b680 100644
--- a/pkgs/by-name/th/thrift-ls/package.nix
+++ b/pkgs/by-name/th/thrift-ls/package.nix
@@ -17,6 +17,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-YoZ2dku84065Ygh9XU6dOwmCkuwX0r8a0Oo8c1HPsS4=";
 
+  postInstall = ''
+    mv $out/bin/thrift-ls $out/bin/thriftls
+  '';
+
   ldflags = [
     "-s"
     "-w"
@@ -26,7 +30,10 @@ buildGoModule rec {
     description = "Thrift Language Server";
     homepage = "https://github.com/joyme123/thrift-ls";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ callumio ];
-    mainProgram = "thrift-ls";
+    maintainers = with lib.maintainers; [
+      callumio
+      hughmandalidis
+    ];
+    mainProgram = "thriftls";
   };
 }
