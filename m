From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! python3Packages.relaxBuildSystemRequiresHook: init
Date: Wed, 31 Jul 2024 15:02:23 +0000
Message-ID: <331315.patch.d19987a69bfc@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315/commits/d19987a69bfc6483594507e5f3c306e3f00f74d2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 330953cc0f49..91eb6652f700 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -192,7 +192,11 @@ in {
   relaxBuildSystemRequiresHook = callPackage ({ makePythonHook, packaging, tomlkit }:
     makePythonHook {
       name = "relax-build-system-requires-hook";
-      propagatedBuildInputs = [ packaging tomlkit ];
+      propagatedBuildInputs = [
+        packaging
+        # minimize dependencies
+        (tomlkit.overridePythonAttrs { doCheck = false; })
+      ];
       substitutions = {
         inherit pythonInterpreter;
         hook = ./relax-build-system-requires-hook.py;
