From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webmesh: 0.1.2 -> 0.17.1
Date: Sat, 24 Aug 2024 05:30:10 +0000
Message-ID: <336948.patch.b4ec5ff8ce7d@nixpkgs.nixlore.dev>
In-Reply-To: <336948@nixpkgs.nixlore.dev>
References: <336948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336948/commits/b4ec5ff8ce7d309e83058174e86591aa06747316
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/webmesh/default.nix | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/webmesh/default.nix b/pkgs/servers/webmesh/default.nix
index 2d1ed1037a9d..25b51d29e734 100644
--- a/pkgs/servers/webmesh/default.nix
+++ b/pkgs/servers/webmesh/default.nix
@@ -1,38 +1,47 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, gitUpdater
+, testers
+, webmesh
 }:
 
 buildGoModule rec {
   pname = "webmesh";
-  version = "0.1.2";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "webmeshproj";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-S7kenBrnhM8V0TdbRe+CJP2XGHG/dZbfGVwdRurPeP8=";
+    hash = "sha256-Inh7j01/xBJgGYmX1tGBRNYjn1N4AO2sywBwZ8yXlsY=";
   };
 
-  vendorHash = "sha256-LBd5IrNFGkEhz+joDv6juL7WuoFyoqCXnmEHFB1K6Nc=";
+  vendorHash = "sha256-xoc7NSdg5bn3aXgcrolJwv8jyrv2HEXFmiCtRXBVwVg=";
 
   CGO_ENABLED = 0;
 
-  subPackages = [ "cmd/node" "cmd/wmctl" ];
+  subPackages = [ "cmd/webmesh-node" "cmd/webmeshd" "cmd/wmctl" ];
 
   ldflags = [
     "-w"
     "-s"
     "-X github.com/webmeshproj/webmesh/pkg/version.Version=${version}"
-    "-X github.com/webmeshproj/webmesh/pkg/version.Commit=v${version}"
+    "-X github.com/webmeshproj/webmesh/pkg/version.GitCommit=v${version}"
   ];
 
-  postInstall = ''
-    mv $out/bin/node $out/bin/webmesh-node
-  '';
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      webmesh-version = testers.testVersion {
+        package = webmesh;
+      };
+    };
+  };
 
   meta = with lib; {
     description = "Simple, distributed, zero-configuration WireGuard mesh provider";
+    mainProgram = "webmesh-node";
     homepage = "https://webmeshproj.github.io";
     license = licenses.asl20;
     maintainers = with maintainers; [ bbigras ];
