From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] lix: 2.90-beta.1 -> 2.90.0-rc1 (#322338)
Date: Thu, 04 Jul 2024 13:33:15 +0000
Message-ID: <324561.patch.f53091881119@nixpkgs.nixlore.dev>
In-Reply-To: <324561@nixpkgs.nixlore.dev>
References: <324561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324561/commits/f530918811195338f767ef862896ea7d47a2d9c7
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RC1 is now out, enjoy your "Vanilla" ice cream responsibly!

https: //git.lix.systems/lix-project/lix/commits/tag/2.90.0-rc1
Change-Id: I0a9c5c4d61ba9dac32a841caa03c06090610f3b9
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit 0f915671e8733dd0e8e255146ea7eed7b26083b9)

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/common.nix  | 2 +-
 pkgs/tools/package-management/lix/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
index fe77830d56f1..ffc0bde9750e 100644
--- a/pkgs/tools/package-management/lix/common.nix
+++ b/pkgs/tools/package-management/lix/common.nix
@@ -218,7 +218,7 @@ let
         echo "file binary-dist $out/bin/nix" >> $out/nix-support/hydra-build-products
       ''
       + lib.optionalString stdenv.isDarwin ''
-        for lib in libnixutil.dylib libnixexpr.dylib; do
+        for lib in liblixutil.dylib liblixexpr.dylib; do
           install_name_tool \
             -change "${lib.getLib boost}/lib/libboost_context.dylib" \
             "$out/lib/libboost_context.dylib" \
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 9a03e64f8b8f..e69fd534a8cb 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -49,9 +49,9 @@ in
 lib.makeExtensible (self: ({
   lix_2_90 = (
     common {
-      version = "2.90-beta.1";
-      hash = "sha256-REWlo2RYHfJkxnmZTEJu3Cd/2VM+wjjpPy7Xi4BdDTQ=";
-      docCargoHash = "sha256-oH248kR4Of0MhcY2DYxNX0A+/XJ3L+UuIpBKn3sJt54=";
+      version = "2.90.0-rc1";
+      hash = "sha256-WY7BGnu5PnbK4O8cKKv9kvxwzZIGbIQUQLGPHFXitI0=";
+      docCargoHash = "sha256-V/MEC2aRlVrt/IKozyYZvZTXENrtDS/wsV08/ao4TCw=";
     }
   );
 
