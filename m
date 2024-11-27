From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] simplify
Date: Wed, 27 Nov 2024 20:55:44 +0000
Message-ID: <359668.patch.952749250947@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/952749250947cbf87830df8613aab0b6166463c2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 085310a1f4d7..5aac0bac875e 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -561,7 +561,7 @@ rec {
   # results in undefined behaviour. Use associateWithAttrPath' instead if you
   # need to handle multiple instances of the same string.
   associateWithAttrPath = associateWithAttrPath' (name: path: { ${name} = path; }) (
-    recursor: remaining: concatMapAttrs (name: value: recursor name value) remaining
+    recursor: remaining: concatMapAttrs recursor remaining
   ) [ ] null;
 
   /**
