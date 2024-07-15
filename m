From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.joplin: mark broken
Date: Mon, 15 Jul 2024 08:48:59 +0000
Message-ID: <327313.patch.635ee0ff40ce@nixpkgs.nixlore.dev>
In-Reply-To: <327313@nixpkgs.nixlore.dev>
References: <327313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327313/commits/635ee0ff40ce919a88c9c81c4d799b3682b8cd04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index f75781980489..9e8d268f1cf6 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -121,6 +121,11 @@ final: prev: {
         };
       }
     ] ++ oldAttrs.dependencies;
+
+    meta = oldAttrs.meta // {
+      # ModuleNotFoundError: No module named 'distutils'
+      broken = true;
+    };
   });
 
   jsonplaceholder = prev.jsonplaceholder.override {
