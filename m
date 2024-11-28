From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] fixup! lib.packagesFromDirectoryRecursive: default to creating new scopes when `newScope` is provided
Date: Thu, 28 Nov 2024 21:56:15 +0000
Message-ID: <359984.patch.8e448eec5443@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/8e448eec5443a0bab83cf3291bec5ca789bce4e0
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 55e3e02d8514..041151c121d4 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -459,7 +459,7 @@ in
       newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
       directory,
       # recurseIntoDirectory can modify the function used when processing directory entries
-      #  and recurseArgs can (optionally) hold data for its use ; see nixdoc above
+      #  and recurseArgs can (optionally) hold data for its use ; see function documentation
       recurseArgs ? throw "lib.packagesFromDirectoryRecursive: recurseArgs wasn't passed in args",
       recurseIntoDirectory ?
         if args ? newScope then
