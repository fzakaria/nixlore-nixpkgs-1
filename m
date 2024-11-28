From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] fixup! lib.packagesFromDirectoryRecursive: drop open recursion from API surface
Date: Thu, 28 Nov 2024 21:56:22 +0000
Message-ID: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/168b2ab6838ad590c01a1e7a4a7d089fa1475f44
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index fd257c30c034..c3e44137c42d 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -415,7 +415,7 @@ in
       # See:
       #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
       #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-      recurseIntoAttrs (makeScope args.newScope (self:
+      recurseIntoAttrs (makeScope newScope (self:
         # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
         processDir (args // {
           inherit (self) callPackage newScope;
