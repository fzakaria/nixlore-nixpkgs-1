From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: Add documentation for mkOverride
Date: Sat, 31 May 2025 20:00:34 +0000
Message-ID: <412746.patch.84c4dbc7652d@nixpkgs.nixlore.dev>
In-Reply-To: <412746@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746/commits/84c4dbc7652d006403cbda2284dc1c7e8dc61dfd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkOverride is used in many places, but to newcomers, it is unclear what
it does or how it works. This hopefully clears that up
---
 lib/modules.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index d6061ec6d039..db168386c6c2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1377,6 +1377,36 @@ let
   */
   mkDefinition = args@{ file, value, ... }: args // { _type = "definition"; };
 
+  /**
+    Produce a _property_ or "modifier" that assigns the given priority to an option definition.
+
+    The priority mechanism is responsible for ignoring defaults when user-defined definitions are set, and ignoring regular definitions when `mkForce` is used.
+
+    Given a list of definitions, only those with the highest priority (lowest number) are merged (if applicable) to become the option value.
+
+    # Input
+
+    - `priority` (number): How to prioritise the value (high number -> lower priority, low number -> higher priority)
+    - `value` (any): The value to prioritise.
+
+    # Example
+
+     In one file the Nextcloud service could be enabled by default, but depending on some condition that could be overridden.
+
+    **configuration.nix**
+    ```nix
+    {
+      services.nextcloud.enable = lib.mkDefault true;
+    }
+    ```
+
+    **my-module.nix**
+    ```nix
+    {
+      services.nextcloud.enable = lib.mkOverride 50 false;
+    }
+    ```
+  */
   mkOverride = priority: content: {
     _type = "override";
     inherit priority content;
