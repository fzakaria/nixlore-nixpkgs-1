From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/modules: Memoize functionArgs lookup
Date: Wed, 03 Jul 2024 09:15:03 +0000
Message-ID: <324268.patch.88a9a933c455@nixpkgs.nixlore.dev>
In-Reply-To: <324268@nixpkgs.nixlore.dev>
References: <324268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324268/commits/88a9a933c455d5e87d2ce88d108f93ae32826394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would also make specialArgs-lib.nix pass.
---
 lib/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 04207203f8f2..cd7e34ceb2f1 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -14,6 +14,7 @@ let
     elem
     filter
     foldl'
+    functionArgs
     getAttrFromPath
     head
     id
@@ -507,7 +508,7 @@ let
       extraArgs = mapAttrs (name: _:
         addErrorContext (context name)
           (args.${name} or config._module.args.${name})
-      ) (lib.functionArgs f);
+      ) (functionArgs f);
 
       # Note: we append in the opposite order such that we can add an error
       # context on the explicit arguments of "args" too. This update
