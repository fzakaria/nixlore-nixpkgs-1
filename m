From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: add doc warning to addCheck
Date: Fri, 30 May 2025 14:24:20 +0000
Message-ID: <412364.patch.7063762d1352@nixpkgs.nixlore.dev>
In-Reply-To: <412364@nixpkgs.nixlore.dev>
References: <412364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412364/commits/7063762d13524286c73085a3c986b2595ed5e10e
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 715da842ac01..5ef16ef2a0a3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1455,8 +1455,14 @@ let
           nestedTypes.coercedType = coercedType;
           nestedTypes.finalType = finalType;
         };
-
-      # Augment the given type with an additional type check function.
+      /**
+        Augment the given type with an additional type check function.
+
+        :::{.warning}
+        This function has some broken behavior see: [#396021](https://github.com/NixOS/nixpkgs/issues/396021)
+        Fixing is not trivial, we appreciate any help!
+        :::
+      */
       addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
     };
