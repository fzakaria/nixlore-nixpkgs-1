From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/types.nix: Remove duplicate user documentation
Date: Fri, 16 May 2025 10:06:08 +0000
Message-ID: <407575.patch.e938d5b77a59@nixpkgs.nixlore.dev>
In-Reply-To: <407575@nixpkgs.nixlore.dev>
References: <407575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407575/commits/e938d5b77a59111e56e9bfc34bb3444641e579d9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 73d59309e91b..c0fcf5dae0c7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1456,8 +1456,9 @@ let
           nestedTypes.finalType = finalType;
         };
 
-      # A list of attrnames is coerced into an attrset of bools by
-      # setting the values to true.
+      # Tests: lib/tests/modules/types.nix
+      # Docs: nixos/doc/manual/development/option-types.section.md
+      # Docs: https://nixos.org/manual/nixos/unstable/#sec-option-types-basic
       attrNamesToTrue = coercedTo (types.listOf types.str) (
         enabledList: lib.genAttrs enabledList (_attrName: true)
       ) (types.attrsOf types.bool);
