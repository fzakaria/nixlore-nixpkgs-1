From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] lib/types: add 'checkDefsForError' utility for checking defs with a given check
Date: Thu, 20 Mar 2025 11:42:38 +0000
Message-ID: <391544.patch.648dbed1d690@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544/commits/648dbed1d6903931745babf6bf686b0631970538
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 9ef1712ef1d1..88c5effd07f1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -100,6 +100,13 @@ let
       }is accessed, use `${lib.optionalString (loc != null) "type."}nestedTypes.elemType` instead.
     '' payload.elemType;
 
+  checkDefsForError =
+    check: loc: defs:
+    let
+      invalidDefs = filter (def: !check def.value) defs;
+    in
+    if invalidDefs != [ ] then "Definition values: ${showDefs invalidDefs}" else null;
+
   outer_types = rec {
     isType = type: x: (x._type or "") == type;
 
