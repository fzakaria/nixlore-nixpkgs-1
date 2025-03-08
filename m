From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] fix(zarf): nixfmt file formatting
Date: Sat, 08 Mar 2025 19:06:12 +0000
Message-ID: <388272.patch.bfbb32f4c353@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/bfbb32f4c353d2f60379a47f2fcd40339e5d9990
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 40222f419a1f..23873fce95d4 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -10,10 +10,14 @@ let
 
   # Define the architecture-specific URLs
   urls = {
-    "x86_64-linux" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_amd64";
-    "aarch64-linux" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_arm64";
-    "x86_64-darwin" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_amd64";
-    "aarch64-darwin" = "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_arm64";
+    "x86_64-linux" =
+      "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_amd64";
+    "aarch64-linux" =
+      "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Linux_arm64";
+    "x86_64-darwin" =
+      "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_amd64";
+    "aarch64-darwin" =
+      "https://github.com/zarf-dev/zarf/releases/download/v${version}/zarf_v${version}_Darwin_arm64";
   };
 
   hashes = {
@@ -29,7 +33,8 @@ let
     sha256 = hashes.${platform} or (throw "Missing hash for platform: ${platform}");
   };
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   pname = "zarf";
   inherit version src;
 
@@ -54,7 +59,10 @@ in stdenv.mkDerivation {
     description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     homepage = "https://github.com/zarf-dev/zarf";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ragingpastry brandtkeller ];
+    maintainers = with maintainers; [
+      ragingpastry
+      brandtkeller
+    ];
     platforms = builtins.attrNames urls;
   };
 }
