From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] initial `getSubOptions`
Date: Wed, 14 Aug 2024 17:55:31 +0000
Message-ID: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/4432827b76e5a620445bdb8b2827512dac15e5bb
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types/record.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/types/record.nix b/lib/types/record.nix
index 63cdd8212c8b..87f4d3b1554d 100644
--- a/lib/types/record.nix
+++ b/lib/types/record.nix
@@ -103,7 +103,10 @@ let
       nestedTypes = lib.optionalAttrs (freeformType != null) {
         inherit freeformType;
       };
-      # TODO: getSubOptions for documentation purposes, etc
+      # TODO: include `_freeformOptions`
+      getSubOptions = prefix: lib.mapAttrs (name: field:
+        mergeDefinitions (prefix ++ [ name ]) field.type [ ]
+      ) checkedFields;
     };
 
 in
