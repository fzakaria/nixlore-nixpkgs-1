From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.fla-core: 0.6.0 -> 0.6.1
Date: Fri, 11 Dec 2026 15:53:05 +0000
Message-ID: <600860.patch.1c99db2342d2@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/1c99db2342d2910f1bf275397c28a528bfe0d25b
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fla-core/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fla-core/default.nix b/pkgs/development/python-modules/fla-core/default.nix
index 6ef49fc2e6e8..6603fd9768b1 100644
--- a/pkgs/development/python-modules/fla-core/default.nix
+++ b/pkgs/development/python-modules/fla-core/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fla-core";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fla-org";
     repo = "flash-linear-attention";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S09FoA3t1xnFKLimzqqcUKOJpuWHLXwq6dk3SIO1q9c=";
+    hash = "sha256-5zYE0KZyCcJ8oMTC7JM7O8SfGHquI14sjoobFtDplXo=";
   };
 
   # Upstream publishes two packages from the same repo: fla-core (fla/{ops,modules,utils}) and
@@ -93,5 +93,9 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     teams = [ lib.teams.cuda ];
+    badPlatforms = [
+      # fla.ops unconditionally imports triton, which is not available on darwin
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 })
