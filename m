From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] fixup! lib.packagesFromDirectoryRecursive: Add example use of `recurseIntoDirectory`
Date: Thu, 28 Nov 2024 21:56:17 +0000
Message-ID: <359984.patch.91f94d89d39c@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/91f94d89d39cfb099eeaf9c7695f04147b68e030
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index e359b57f7363..7443c87b8129 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -421,8 +421,8 @@ in
       recurseIntoDirectory = processDir: args: let
         result = processDir args;
       in result // {
-        recurseForDerivations = with lib;
-          any (child: isDerivation child || child.recurseForDerivations or false) result;
+        recurseForDerivations =
+          lib.any (child: lib.isDerivation child || child.recurseForDerivations or false) result;
       };
     }
     ```
