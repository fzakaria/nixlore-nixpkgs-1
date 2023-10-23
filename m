From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tandoor-recipes: Refer back to service configuration in test
Date: Mon, 23 Oct 2023 06:34:38 +0000
Message-ID: <262864.patch.8f5b64be9384@nixpkgs.nixlore.dev>
In-Reply-To: <262864@nixpkgs.nixlore.dev>
References: <262864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262864/commits/8f5b64be93844a24800f4cbd2ca56cc284aa77ec
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of hardcoding values which might change.
---
 nixos/tests/tandoor-recipes.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/tandoor-recipes.nix b/nixos/tests/tandoor-recipes.nix
index f3369da99a05..a1c9ace26d85 100644
--- a/nixos/tests/tandoor-recipes.nix
+++ b/nixos/tests/tandoor-recipes.nix
@@ -8,11 +8,11 @@ import ./make-test-python.nix ({ lib, ... }: {
     };
   };
 
-  testScript = ''
+  testScript = {nodes, ...}: ''
     machine.wait_for_unit("tandoor-recipes.service")
 
     with subtest("Web interface gets ready"):
         # Wait until server accepts connections
-        machine.wait_until_succeeds("curl -fs localhost:8080")
+        machine.wait_until_succeeds("curl -fs ${nodes.machine.services.tandoor-recipes.address}:${toString nodes.machine.services.tandoor-recipes.port}")
   '';
 })
