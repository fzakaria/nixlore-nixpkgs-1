From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] evalModules: Eliminate one intermediate environment
Date: Sun, 03 Mar 2024 07:33:06 +0000
Message-ID: <292964.patch.0f5efc172c4d@nixpkgs.nixlore.dev>
In-Reply-To: <292964@nixpkgs.nixlore.dev>
References: <292964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292964/commits/0f5efc172c4dea9048983cbf420b90accaedb12e
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 61964d466781..88a2bfdf0d62 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -226,12 +226,13 @@ let
       };
 
       merged =
-        let collected = collectModules
+        mergeModules prefix (reverseList (
+          collectModules
           class
           (specialArgs.modulesPath or "")
           (regularModules ++ [ internalModule ])
-          ({ inherit lib options config specialArgs; } // specialArgs);
-        in mergeModules prefix (reverseList collected);
+          ({ inherit lib options config specialArgs; } // specialArgs)
+        ));
 
       options = merged.matchedOptions;
 
