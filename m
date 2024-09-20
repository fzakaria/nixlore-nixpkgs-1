From: "Bojun Ren" <bj.ren.coding@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xmake: fix build on x86_64-darwin
Date: Fri, 20 Sep 2024 05:28:02 +0000
Message-ID: <343185.patch.a94fd59ceb8e@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185/commits/a94fd59ceb8e36bec98e2e0a2c2524b8b62861b9
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmake requires macOS SDK >= 10.13.0, but Nixpkgs sticks to macOS 10.12.0 for
x86_64-darwin now. Use 11.0 SDK as recommended by the doc.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fb008387e5c..68e5a813e944 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18916,8 +18916,8 @@ with pkgs;
 
   webdis = callPackage ../development/tools/database/webdis { };
 
-  xmake = callPackage ../development/tools/build-managers/xmake {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  xmake = darwin.apple_sdk_11_0.callPackage ../development/tools/build-managers/xmake {
+    inherit (darwin.apple_sdk_11_0.frameworks) CoreServices;
   };
 
   xc3sprog = callPackage ../development/embedded/xc3sprog { };
