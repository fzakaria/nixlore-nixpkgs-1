From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos: meta.tests: Handle recurseIntoAttrs
Date: Wed, 04 Jun 2025 12:55:49 +0000
Message-ID: <413892.patch.77e4fc144695@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/77e4fc14469542baa2c1e06d33397bb67d4aced5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/meta.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 585813c34e52..05b9a4a32d73 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -100,8 +100,11 @@ let
       */
       filterForNixBuild =
         paths:
-        # Two calls to `attrValues` because we have exactly two layers to flatten.
-        lib.concatMap lib.attrValues (lib.attrValues (filter paths));
+        let
+          flattenPackageSet = ps: lib.attrValues (lib.removeAttrs ps [ "recurseForDerivations" ]);
+        in
+        # Two calls to `flattenPackageSet` because we have exactly two layers to flatten.
+        lib.concatMap flattenPackageSet (flattenPackageSet (filter paths));
     };
   };
 
