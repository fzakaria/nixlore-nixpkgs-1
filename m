From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/30] docs: Improve comments on pipe, map functions
Date: Mon, 30 Jun 2025 15:14:30 +0000
Message-ID: <421273.patch.989dba10d3f4@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/989dba10d3f4f3a5dddbd6fa959e495b0afd0748
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 2b9e58b3b2f2..3dfcccf34ac3 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -187,7 +187,8 @@ stdenv.mkDerivation rec {
   #   |> (data: map (item: data.base // item) data.item-list)
   #   |> map makeDesktopItem;
 
-  # lib.pipe takes 2 arguments: initial-data & list-of-funnctions
+  # https://noogle.dev/f/lib/pipe
+  # lib.pipe :: value [functions]
   desktopItems = lib.pipe
 
     # Abstracted attrset of names
@@ -248,6 +249,9 @@ stdenv.mkDerivation rec {
 
       })
 
+      # https://nix.dev/manual/nix/2.28/nix-2.28.html#builtins-map
+      # map :: function [items]
+
       # Merge/update item attrsets into `base` to get complete items
       (data: map (item: data.base // item) data.item-list)
 
