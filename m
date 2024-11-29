From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/41] nixos-rebuild-ng: rename template file to not trigger CI
Date: Fri, 29 Nov 2024 20:14:10 +0000
Message-ID: <360215.patch.6c3ba91ce46f@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/6c3ba91ce46f66c455aa895e8e249bf5ee2a7a3f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py |  2 +-
 .../src/nixos_rebuild/repl.nix.template       | 41 +++++++++++++++++++
 .../src/nixos_rebuild/repl.template.nix       | 40 ------------------
 3 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
 delete mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.template.nix

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index ccf927a5e59f..5247a2991b1b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -21,7 +21,7 @@ from .process import run_wrapper
 from .utils import Args, dict_to_flags
 
 FLAKE_FLAGS: Final = ["--extra-experimental-features", "nix-command flakes"]
-FLAKE_REPL_TEMPLATE: Final = "repl.template.nix"
+FLAKE_REPL_TEMPLATE: Final = "repl.nix.template"
 logger = logging.getLogger(__name__)
 
 
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
new file mode 100644
index 000000000000..17db87423711
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
@@ -0,0 +1,41 @@
+# vim: set syntax=nix:
+let
+  flake = builtins.getFlake ''${flake_path}'';
+  configuration = flake.${flake_attr};
+  motd = ''
+    $${"\n"}
+    Hello and welcome to the NixOS configuration
+        ${flake_attr}
+        in ${flake_path}
+
+    The following is loaded into nix repl's scope:
+
+        - ${blue}config${reset}   All option values
+        - ${blue}options${reset}  Option data and metadata
+        - ${blue}pkgs${reset}     Nixpkgs package set
+        - ${blue}lib${reset}      Nixpkgs library functions
+        - other module arguments
+
+        - ${blue}flake${reset}    Flake outputs, inputs and source info of ${flake_path}
+
+    Use tab completion to browse around ${blue}config${reset}.
+
+    Use ${bold}:r${reset} to ${bold}reload${reset} everything after making a change in the flake.
+      (assuming ${flake_path} is a mutable flake ref)
+
+    See ${bold}:?${reset} for more repl commands.
+
+    ${attention}warning:${reset} nixos-rebuild repl does not currently enforce pure evaluation.
+  '';
+  scope =
+    assert configuration._type or null == ''configuration'';
+    assert configuration.class or ''nixos'' == ''nixos'';
+    configuration._module.args
+    // configuration._module.specialArgs
+    // {
+      inherit (configuration) config options;
+      lib = configuration.lib or configuration.pkgs.lib;
+      inherit flake;
+    };
+in
+builtins.seq scope builtins.trace motd scope
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.template.nix b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.template.nix
deleted file mode 100644
index 0fffd6ecc746..000000000000
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.template.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-let
-  flake = builtins.getFlake ''${flake_path}'';
-  configuration = flake.${flake_attr};
-  motd = ''
-    $${"\n"}
-    Hello and welcome to the NixOS configuration
-        ${flake_attr}
-        in ${flake_path}
-
-    The following is loaded into nix repl's scope:
-
-        - ${blue}config${reset}   All option values
-        - ${blue}options${reset}  Option data and metadata
-        - ${blue}pkgs${reset}     Nixpkgs package set
-        - ${blue}lib${reset}      Nixpkgs library functions
-        - other module arguments
-
-        - ${blue}flake${reset}    Flake outputs, inputs and source info of ${flake_path}
-
-    Use tab completion to browse around ${blue}config${reset}.
-
-    Use ${bold}:r${reset} to ${bold}reload${reset} everything after making a change in the flake.
-      (assuming ${flake_path} is a mutable flake ref)
-
-    See ${bold}:?${reset} for more repl commands.
-
-    ${attention}warning:${reset} nixos-rebuild repl does not currently enforce pure evaluation.
-  '';
-  scope =
-    assert configuration._type or null == ''configuration'';
-    assert configuration.class or ''nixos'' == ''nixos'';
-    configuration._module.args
-    // configuration._module.specialArgs
-    // {
-      inherit (configuration) config options;
-      lib = configuration.lib or configuration.pkgs.lib;
-      inherit flake;
-    };
-in
-builtins.seq scope builtins.trace motd scope
