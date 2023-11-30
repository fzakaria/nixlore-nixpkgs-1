From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.customisation.callPackageWith: use throw, not abort
Date: Thu, 30 Nov 2023 06:47:20 +0000
Message-ID: <271123.patch.f8ea911f7c4e@nixpkgs.nixlore.dev>
In-Reply-To: <271123@nixpkgs.nixlore.dev>
References: <271123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271123/commits/f8ea911f7c4e44b167d4b1b51f6d00ebd93e1ed1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index dec1ab9f4faa..5e290230ca4e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -200,7 +200,9 @@ rec {
       # Only show the error for the first missing argument
       error = errorForArg missingArgs.${head (attrNames missingArgs)};
 
-    in if missingArgs == {} then makeOverridable f allArgs else abort error;
+    in if missingArgs == {}
+       then makeOverridable f allArgs
+       else throw "lib.customisation.callPackageWith: ${error}";
 
 
   /* Like callPackage, but for a function that returns an attribute
