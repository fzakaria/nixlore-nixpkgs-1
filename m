From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/meta: introduce ANY and NONE
Date: Sun, 13 Oct 2024 14:45:59 +0000
Message-ID: <348281.patch.6d37f0705545@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281/commits/6d37f070554593aeb2c9cb45462c20576058a1f4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platform-constraints.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/platform-constraints.nix b/lib/platform-constraints.nix
index 96ef4d6436f6..2a2df8f31790 100644
--- a/lib/platform-constraints.nix
+++ b/lib/platform-constraints.nix
@@ -31,10 +31,13 @@ in
 
 rec {
   constraints =
-    {
+    rec {
       OR = fns: platform: any (fn: fn platform) fns;
       AND = fns: platform: all (fn: fn platform) fns;
       NOT = fn: platform: !fn platform;
+
+      ANY = makeConstraint { };
+      NONE = NOT ANY;
     }
     # Put patterns in this set for convenient use
     // lib.mapAttrs (_: makeConstraint) lib.systems.inspect.patterns
