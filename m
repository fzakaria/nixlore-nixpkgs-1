From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixpkgs-manual: do not use underscores in identifiers
Date: Sun, 11 May 2025 19:48:46 +0000
Message-ID: <406256.patch.060dc1a44303@nixpkgs.nixlore.dev>
In-Reply-To: <406256@nixpkgs.nixlore.dev>
References: <406256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406256/commits/060dc1a44303b52e8777901ed72abfee8e77d945
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commands:

```
redirects rename-identifier module-system-lib-evalModules-return-value-_configurationClass module-system-lib-evalModules-return-value--configurationClass
redirects rename-identifier module-system-lib-evalModules-return-value-_module module-system-lib-evalModules-return-value--module
redirects rename-identifier module-system-lib-evalModules-return-value-_type module-system-lib-evalModules-return-value--type
```
---
 doc/module-system/module-system.chapter.md | 6 +++---
 doc/redirects.json                         | 9 ++++++---
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
index 0c91012eebb4..bd293a3149a8 100644
--- a/doc/module-system/module-system.chapter.md
+++ b/doc/module-system/module-system.chapter.md
@@ -102,16 +102,16 @@ The real work of module evaluation happens while computing the values in `config
 If you do reference multiple `config` (or `options`) from before and after `extendModules`, evaluation performance is the same as with multiple `evalModules` invocations, because the new modules' ability to override existing configuration fundamentally requires constructing a new `config` and `options` fixpoint.
 :::
 
-#### `_module` {#module-system-lib-evalModules-return-value-_module}
+#### `_module` {#module-system-lib-evalModules-return-value--module}
 
 A portion of the configuration tree which is elided from `config`.
 
 <!-- TODO: when markdown migration is complete, make _module docs visible again and reference _module docs. Maybe move those docs into this chapter? -->
 
-#### `_type` {#module-system-lib-evalModules-return-value-_type}
+#### `_type` {#module-system-lib-evalModules-return-value--type}
 
 A nominal type marker, always `"configuration"`.
 
-#### `class` {#module-system-lib-evalModules-return-value-_configurationClass}
+#### `class` {#module-system-lib-evalModules-return-value--configurationClass}
 
 The [`class` argument](#module-system-lib-evalModules-param-class).
diff --git a/doc/redirects.json b/doc/redirects.json
index 4c243c6cc852..263c61571887 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -391,13 +391,16 @@
   "module-system-lib-evalModules-return-value-extendModules": [
     "index.html#module-system-lib-evalModules-return-value-extendModules"
   ],
-  "module-system-lib-evalModules-return-value-_module": [
+  "module-system-lib-evalModules-return-value--module": [
+    "index.html#module-system-lib-evalModules-return-value--module",
     "index.html#module-system-lib-evalModules-return-value-_module"
   ],
-  "module-system-lib-evalModules-return-value-_type": [
+  "module-system-lib-evalModules-return-value--type": [
+    "index.html#module-system-lib-evalModules-return-value--type",
     "index.html#module-system-lib-evalModules-return-value-_type"
   ],
-  "module-system-lib-evalModules-return-value-_configurationClass": [
+  "module-system-lib-evalModules-return-value--configurationClass": [
+    "index.html#module-system-lib-evalModules-return-value--configurationClass",
     "index.html#module-system-lib-evalModules-return-value-_configurationClass"
   ],
   "part-stdenv": [
