From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nuclear: 0.6.30 -> 0.6.31
Date: Sun, 28 Jul 2024 13:18:54 +0000
Message-ID: <330646.patch.69eecebabf5b@nixpkgs.nixlore.dev>
In-Reply-To: <330646@nixpkgs.nixlore.dev>
References: <330646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330646/commits/69eecebabf5bdcade02774934892e363261af2ab
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclear/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index de4c46624221..1ed6df2779c0 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -5,11 +5,15 @@
 }:
 let
   pname = "nuclear";
-  version = "0.6.30";
+  version = "0.6.31";
 
   src = fetchurl {
-    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${pname}-v${version}.AppImage";
-    hash = "sha256-he1uGC1M/nFcKpMM9JKY4oeexJcnzV0ZRxhTjtJz6xw=";
+    # Nuclear currenntly only publishes AppImage releases for x86_64, which is hardcoded in
+    # the package name. We also hardcode the host arch in the release name, but should upstream
+    # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
+    # source URL accordingly.
+    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
+    hash = "sha256-ezho69fDP4OiLpC8KNKc8OIZ++TX4GUinFB6o8MLx3I=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
