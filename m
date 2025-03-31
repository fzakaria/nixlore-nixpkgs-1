From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/modules: Add error context to pushDownProperties call
Date: Mon, 31 Mar 2025 09:19:13 +0000
Message-ID: <394852.patch.4e54797a22c1@nixpkgs.nixlore.dev>
In-Reply-To: <394852@nixpkgs.nixlore.dev>
References: <394852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394852/commits/4e54797a22c121302abc53bab2693349c2b51b85
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index cf6cb5dd92dd..b92148d4cc6d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -649,7 +649,9 @@ let
             (module:
               mapAttrs
                 (n: value:
-                  map (config: { inherit (module) file; inherit config; }) (pushDownProperties value)
+                  map (config: { inherit (module) file; inherit config; }) (
+                    builtins.addErrorContext "while processing definitions from `${module.file}`" (pushDownProperties value)
+                  )
                 )
               module.config
             )
