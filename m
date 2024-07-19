From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: type-check mkEnableOption
Date: Fri, 19 Jul 2024 17:22:55 +0000
Message-ID: <328486.patch.4f273f6006e0@nixpkgs.nixlore.dev>
In-Reply-To: <328486@nixpkgs.nixlore.dev>
References: <328486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328486/commits/4f273f6006e01389e3692f3931a85d305086266f
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index f4d0d9d36cfc..af05e69e8be4 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -95,14 +95,14 @@ rec {
        mkEnableOption "foo"
        => { _type = "option"; default = false; description = "Whether to enable foo."; example = true; type = { ... }; }
   */
-  mkEnableOption =
-    # Name for the created option
-    name: mkOption {
-    default = false;
-    example = true;
-    description = "Whether to enable ${name}.";
-    type = lib.types.bool;
-  };
+  mkEnableOption = name:
+    if ! isString name then throw "mkEnableOption expects a string."
+    else mkOption {
+      default = false;
+      example = true;
+      description = "Whether to enable ${name}.";
+      type = lib.types.bool;
+    };
 
   /* Creates an Option attribute set for an option that specifies the
      package a module should use for some purpose.
