From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] merge attrs directly
Date: Wed, 27 Nov 2024 20:55:43 +0000
Message-ID: <359668.patch.7fd7d274af0c@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/7fd7d274af0c39c0e2b2ad95fd67824ee38f9b14
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 58f663f60fbe..085310a1f4d7 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -560,7 +560,9 @@ rec {
   # The same string MUST NOT be associated with multiple attribute paths. This
   # results in undefined behaviour. Use associateWithAttrPath' instead if you
   # need to handle multiple instances of the same string.
-  associateWithAttrPath = spec: listToAttrs (associateWithAttrPathMultiple [ ] null spec);
+  associateWithAttrPath = associateWithAttrPath' (name: path: { ${name} = path; }) (
+    recursor: remaining: concatMapAttrs (name: value: recursor name value) remaining
+  ) [ ] null;
 
   /**
     Return the specified attributes from a set.
