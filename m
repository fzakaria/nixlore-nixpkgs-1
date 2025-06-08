From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/system-path: add option to control `ignoreCollisions` in `system.path`
Date: Sun, 08 Jun 2025 19:03:37 +0000
Message-ID: <415090.patch.b3455e4e52dc@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090/commits/b3455e4e52dc63d2d9a393635f9dee67def197e1
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index aea9e590657d..eff3319a6ed7 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -86,6 +86,20 @@ in
         '';
       };
 
+      ignoreCollisions = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          There can be collisions when installing outputs of two packages.
+          An example is a collision between the `''${pkg}/bin/cat` binary
+          provided by the `coreutils` and the `uutils-coreutils-noprefix`
+          packages. This option controls whether those collisions are
+          ignored (treated as warnings) or not (treated as errors, build
+          failure). This allows you to figure out which packages have
+          collisions and set a higher priority for package(s) you prefer.
+        '';
+      };
+
       requiredPackagesPriorityOffset = lib.mkOption {
         type = lib.types.int;
         default = 3;
@@ -196,7 +210,7 @@ in
       name = "system-path";
       paths = config.environment.systemPackages;
       inherit (config.environment) pathsToLink extraOutputsToInstall;
-      ignoreCollisions = true;
+      ignoreCollisions = config.environment.ignoreCollisions;
       # !!! Hacky, should modularise.
       # outputs TODO: note that the tools will often not be linked by default
       postBuild = ''
