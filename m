From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] fixup! lib.packagesFromDirectoryRecursive: drop open recursion from API surface
Date: Thu, 28 Nov 2024 21:56:21 +0000
Message-ID: <359984.patch.7477abe6390e@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/7477abe6390e5ceee48a4beeab54d6a7479a2cf4
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index bf34e3c603ba..fd257c30c034 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -307,11 +307,11 @@ in
     # Type
 
     ```
-    packagesFromDirectoryRecursive :: (args :: {
+    packagesFromDirectoryRecursive :: {
       callPackage :: Path -> {} -> a,
       newScope? :: AttrSet -> scope,
       directory :: Path,
-    }) -> AttrSet
+    } -> AttrSet
     ```
 
     # Inputs
