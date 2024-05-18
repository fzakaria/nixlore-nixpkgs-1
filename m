From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: fix darwin build
Date: Sat, 18 May 2024 11:19:16 +0000
Message-ID: <312640.patch.f4185a88763d@nixpkgs.nixlore.dev>
In-Reply-To: <312640@nixpkgs.nixlore.dev>
References: <312640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312640/commits/f4185a88763d26bbe206ff103d87e7591232afef
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32999844a62b..07dd24854455 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40259,7 +40259,7 @@ with pkgs;
   vazir-fonts = callPackage ../data/fonts/vazir-fonts { };
 
   veilid = callPackage ../tools/networking/veilid {
-    inherit (darwin.apple_sdk.frameworks) AppKit Security;
+    inherit (darwin.apple_sdk_11_0.frameworks) AppKit Security;
   };
 
   vhs = callPackage ../applications/misc/vhs { };
