From: "imide" <imide@imide.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bun: add musl packages
Date: Sat, 30 Nov 2024 20:39:49 +0000
Message-ID: <360548.patch.f4ab0ef26655@nixpkgs.nixlore.dev>
In-Reply-To: <360548@nixpkgs.nixlore.dev>
References: <360548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360548/commits/f4ab0ef2665574f70ed0a5ac21863148976c117d
X-GitHub-Login: imide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 1463f4a6a733..a0540d7f8949 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -74,6 +74,10 @@ stdenvNoCC.mkDerivation rec {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64.zip";
         hash = "sha256-Owj9CzH3RVCeH+2caQyA0aMu8rPI0FlYP2Q/aWY5vSE=";
       };
+      "aarch64-linux-musl" = fetchurl {
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-aarch64-musl.zip";
+        hash = "sha256-iK9MGuAC+lo/zcuHWxUfPjpODCs5OdkfjWQqBuTP3Q8=";
+      };
       "x86_64-darwin" = fetchurl {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
         hash = "sha256-7lzgdES6OfY1RKUUEloV6AfuFyAkcvzG3uRnE0z5DoA=";
@@ -82,6 +86,10 @@ stdenvNoCC.mkDerivation rec {
         url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64.zip";
         hash = "sha256-ph2lNX4o1Jd/zNSFH+1i/02j6jOFMAXH3ZPayAvFOTI=";
       };
+      "x86_64-linux-musl" = fetchurl {
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64-musl.zip";
+        hash = "sha256-WBDsC946FYyypBfNbxI3EurJDqLhg6ZML5f8t6QNJJU=";
+      };
     };
     updateScript = writeShellScript "update-bun" ''
       set -o errexit
@@ -111,9 +119,6 @@ stdenvNoCC.mkDerivation rec {
     mainProgram = "bun";
     maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower diogomdp imide ];
     platforms = builtins.attrNames passthru.sources;
-    # Broken for Musl at 2024-01-13, tracking issue:
-    # https://github.com/NixOS/nixpkgs/issues/280716
-    broken = stdenvNoCC.hostPlatform.isMusl;
 
     # Hangs when run via Rosetta 2 on Apple Silicon
     hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
