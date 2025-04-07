From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/options: introduce mkSubmoduleAttrsOption
Date: Mon, 07 Apr 2025 06:35:38 +0000
Message-ID: <396742.patch.a2940b5fddce@nixpkgs.nixlore.dev>
In-Reply-To: <396742@nixpkgs.nixlore.dev>
References: <396742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396742/commits/a2940b5fddce801d052a1cddf1205511f7d4b4e3
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usage pattern is fairly common for implementing multi-instance
structured objects in the module system:

mkOption { type = attrsOf (submodule foo); }

but results in many layers of nested parentheses and can be confusing
to read, especially if RFC-style nixfmt is in use.

Using this function instead allows fewer levels of nested parentheses
and indentation, reducing the amount of perceptual overhead needed to
write a module (where do I have to put which closing parenthesis? And
where do the semicolons go?) as well as the visual noise when reading
them.

A common workaround in existing modules is to extract the options or
the whole submodule into a let binding, but this detaches the
structure of the option definitions from that of the corresponding
config, so reading the code for a module involves much more jumping
around.
---
 lib/default.nix |  1 +
 lib/options.nix | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index e671fcf9546d..13e152d27a05 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -493,6 +493,7 @@ let
         mkOption
         mkPackageOption
         mkPackageOptionMD
+        mkSubmoduleAttrsOption
         literalMD
         ;
       inherit (self.types)
diff --git a/lib/options.nix b/lib/options.nix
index 85ce6ca77e92..f7ff0e4b7ffa 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -26,6 +26,7 @@ let
     optional
     optionals
     take
+    types
     ;
   inherit (lib.attrsets)
     attrByPath
@@ -345,6 +346,19 @@ rec {
   */
   mkPackageOptionMD = lib.warn "mkPackageOptionMD is deprecated and will be removed in 25.05; please use mkPackageOption." mkPackageOption;
 
+  /**
+    Make an option with `attrsOf (submodule submodule)` as its type.
+
+    This can reduce levels of parenthesis nesting significantly when
+    writing a module that supports multiple instances of some
+    component.
+  */
+  mkSubmoduleAttrsOption =
+    submodule:
+    mkOption {
+      type = types.attrsOf (types.submodule submodule);
+    };
+
   /**
     This option accepts arbitrary definitions, but it does not produce an option value.
 
