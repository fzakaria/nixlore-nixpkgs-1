From: "Akshat Agarwal" <hey@akshat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotools: use go 1.21 for build
Date: Wed, 25 Oct 2023 10:53:42 +0000
Message-ID: <263318.patch.653ec7bad1fd@nixpkgs.nixlore.dev>
In-Reply-To: <263318@nixpkgs.nixlore.dev>
References: <263318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263318/commits/653ec7bad1fd8641ea251c3cde19370153039f8f
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f2102cb2dba..3fad52c6428f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28453,7 +28453,9 @@ with pkgs;
 
   gotestfmt = callPackage ../development/tools/gotestfmt { };
 
-  gotools = callPackage ../development/tools/gotools { };
+  gotools = callPackage ../development/tools/gotools {
+    buildGoModule = buildGo121Module;
+  };
 
   gotop = callPackage ../tools/system/gotop {
     inherit (darwin.apple_sdk.frameworks) IOKit;
