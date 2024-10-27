From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.wrapFish: document with docstrings
Date: Sun, 27 Oct 2024 12:30:59 +0000
Message-ID: <351645.patch.940f8171191b@nixpkgs.nixlore.dev>
In-Reply-To: <351645@nixpkgs.nixlore.dev>
References: <351645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351645/commits/940f8171191b481f824c93eb45e0bca099566f26
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is also (a bit less verbosely) documented in the manual
this documentation will eventually replace the one in the manual
---
 pkgs/shells/fish/wrapper.nix | 89 ++++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
index 7831e861e2da..29a7a1ce9bdf 100644
--- a/pkgs/shells/fish/wrapper.nix
+++ b/pkgs/shells/fish/wrapper.nix
@@ -6,6 +6,95 @@
 }:
 
 lib.makeOverridable (
+  /**
+    Creates a wrapped fish shell binary with some plugins, completions,
+    configuration snippets and functions sourced from the function
+    arguments.
+
+    This can for example be used as a convenient way to test fish plugins
+    and scripts without having to alter the environment.
+
+    # Type
+
+    ```pseudocode
+    wrapFish :: {
+      completionDirs :: [Path] ?,
+      functionDirs :: [Path] ?,
+      confDirs :: [Path] ?,
+      pluginPkgs :: [Derivation] ?,
+      localConfig :: String ?,
+      shellAliases :: {
+        [ N :: T ] :: String
+      } ?,
+      runtimeInputs :: [Derivation] ?,
+    } -> Derivation
+    ```
+
+    # Example
+
+    ::: {.example}
+    ```nix
+    wrapFish {
+      pluginPkgs = with fishPlugins; [
+        pure
+        foreign-env
+      ];
+      completionDirs = [ ];
+      functionDirs = [ ];
+      confDirs = [ "/path/to/some/fish/init/dir/" ];
+      shellAliases = {
+        hello = "echo 'Hello World!'";
+        bye = "echo 'Bye World!'; exit";
+      };
+      runtimeInputs = with pkgs; [
+        curl
+        w3m
+      ];
+    }
+    ```
+    :::
+
+    # Arguments
+
+    All arguments are optional.
+
+    ## `completionDirs` (list of paths)
+
+    Directories containing fish completions which will be prepended to
+    {env}`fish_complete_paths` in the environment of the resulting wrapped
+    fish binary.
+
+    ## `functionDirs` (list of paths)
+
+    Directories containing fish functions which will be prepended to
+    {env}`fish_function_path` in the environment of the resulting wrapped
+    fish binary.
+
+    ## `confDirs` (list of paths)
+
+    Directories containing fish code which will be sourced by the resulting
+    wrapped fish binary.
+
+    ## `pluginPkgs` (list of derivations)
+
+    Derivations, usually from the package set `fishPlugins`, that will be
+    added to the resulting wrapped fish binary.
+
+    ## `localConfig` (string)
+
+    String containing a fish script which will be sourced by the resulting
+    wrapped fish binary.
+
+    ## `shellAliases` (attribute set of strings)
+
+    Shell aliases that will be made available in the resulting wrapped fish
+    binary.
+
+    ## `runtimeInputs` (list of derivations)
+
+    A list of Derivations that will be added to the {env}`PATH` of the
+    resulting wrapped fish binary.
+  */
   {
     completionDirs ? [ ],
     functionDirs ? [ ],
