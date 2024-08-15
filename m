From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: allow passing `system` to release-lib
Date: Thu, 15 Aug 2024 12:08:34 +0000
Message-ID: <334840.patch.40dc65f56d85@nixpkgs.nixlore.dev>
In-Reply-To: <334840@nixpkgs.nixlore.dev>
References: <334840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334840/commits/40dc65f56d8586a6bfb40f04ecf13dfff952a4b6
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index d8bbbbad4ce1..032820fd923c 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -43,7 +43,8 @@ in
       inHydra = true;
     };
   },
-}:
+  ...
+}@args:
 
 assert builtins.elem variant [
   "cuda"
@@ -52,7 +53,9 @@ assert builtins.elem variant [
 ];
 
 let
-  release-lib = import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
+  release-lib = import ./release-lib.nix (
+    { inherit supportedSystems nixpkgsArgs; } // builtins.removeAttrs args [ "variant" ]
+  );
 
   inherit (release-lib) lib;
   inherit (release-lib)
