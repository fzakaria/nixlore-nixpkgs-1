From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dcgm: fix build by using static yaml-cpp
Date: Thu, 29 Feb 2024 23:20:30 +0000
Message-ID: <292459.patch.ca5b44fbd011@nixpkgs.nixlore.dev>
In-Reply-To: <292459@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459/commits/ca5b44fbd011933618be66ad9bd40decf0aa9192
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dcgm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
index f3ebdf1427eb..63fb669d922c 100644
--- a/pkgs/os-specific/linux/dcgm/default.nix
+++ b/pkgs/os-specific/linux/dcgm/default.nix
@@ -26,6 +26,7 @@ let
   });
 
   jsoncpp-static = jsoncpp.override { enableStatic = true; };
+  yaml-cpp-static = yaml-cpp.override { static = true; };
 
   # DCGM depends on 3 different versions of CUDA at the same time.
   # The runtime closure, thankfully, is quite small because most things
@@ -123,7 +124,7 @@ in gcc11Stdenv.mkDerivation rec {
     fmt_9
     jsoncpp-static
     libevent-nossl-static
-    yaml-cpp
+    yaml-cpp-static
   ];
 
   disallowedReferences = lib.concatMap (x: x.pkgSet) cudaPackageSetByVersion;
