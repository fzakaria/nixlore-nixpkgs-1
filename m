From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/meta: factor out makeConstraint
Date: Sun, 13 Oct 2024 14:45:58 +0000
Message-ID: <348281.patch.bf7b10be644a@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281/commits/bf7b10be644aaed444723385f607aadb5538e3b9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DRY and this allows external use
---
 lib/platform-constraints.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/platform-constraints.nix b/lib/platform-constraints.nix
index e572d611540d..96ef4d6436f6 100644
--- a/lib/platform-constraints.nix
+++ b/lib/platform-constraints.nix
@@ -29,16 +29,18 @@ let
 
 in
 
-{
+rec {
   constraints =
     {
       OR = fns: platform: any (fn: fn platform) fns;
       AND = fns: platform: all (fn: fn platform) fns;
-      NOT = fn: platform: ! fn platform;
+      NOT = fn: platform: !fn platform;
     }
     # Put patterns in this set for convenient use
-    // lib.mapAttrs (_: pattern: platform: platformMatch platform pattern) lib.systems.inspect.patterns
+    // lib.mapAttrs (_: makeConstraint) lib.systems.inspect.patterns
     # Platform patterns too. We can just do this because platforms (i.e. `hostPlatform`) have all of these
     # mashed together too.
-    // lib.mapAttrs (_: pattern: platform: platformMatch platform pattern) lib.systems.inspect.platformPatterns;
+    // lib.mapAttrs (_: makeConstraint) lib.systems.inspect.platformPatterns;
+
+  makeConstraint = pattern: platform: platformMatch platform pattern;
 }
