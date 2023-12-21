From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.13.8 -> 3.16.5
Date: Thu, 21 Dec 2023 23:08:28 +0000
Message-ID: <275913.patch.a8ba66f49ac9@nixpkgs.nixlore.dev>
In-Reply-To: <275913@nixpkgs.nixlore.dev>
References: <275913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275913/commits/a8ba66f49ac9c1234ef4581c326c0edddab87914
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/artifacts/hashes.nix    |  50 +--
 .../development/compilers/flutter/default.nix |  30 +-
 .../flutter/lockfiles/stable/deps.json        | 296 +++++++++++-------
 3 files changed, 221 insertions(+), 155 deletions(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/hashes.nix b/pkgs/development/compilers/flutter/artifacts/hashes.nix
index 551975acf662..2769268055d7 100644
--- a/pkgs/development/compilers/flutter/artifacts/hashes.nix
+++ b/pkgs/development/compilers/flutter/artifacts/hashes.nix
@@ -30,46 +30,46 @@
 # aarch64-darwin as a host is not yet supported.
 # https://github.com/flutter/flutter/issues/60118
 {
-  "3.13.8" = {
+  "3.16.5" = {
     android = {
-      x86_64-linux = "sha256-Uc36aBq8wQo2aEvjAPOoixZElWOE/GNRm2GUfhbwT3Y=";
-      aarch64-linux = "sha256-Uc36aBq8wQo2aEvjAPOoixZElWOE/GNRm2GUfhbwT3Y=";
-      x86_64-darwin = "sha256-v/6/GTj7732fEOIgSaoM00yaw2qNwOMuvbuoCvii7vQ=";
+      x86_64-linux = "sha256-kg5nsPlgVlaVO9C7Ve38MUyTyWSmCanWSE1Y+yyJtqE=";
+      # aarch64-linux = "sha256-Uc36aBq8wQo2aEvjAPOoixZElWOE/GNRm2GUfhbwT3Y=";
+      # x86_64-darwin = "sha256-v/6/GTj7732fEOIgSaoM00yaw2qNwOMuvbuoCvii7vQ=";
     };
     fuchsia = {
-      x86_64-linux = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
-      aarch64-linux = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
-      x86_64-darwin = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
+      # x86_64-linux = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
+      # aarch64-linux = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
+      # x86_64-darwin = "sha256-eu0BERdz53CkSexbpu3KA7O6Q4g0s9SGD3t1Snsk3Fk=";
     };
     ios = {
-      x86_64-linux = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
-      aarch64-linux = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
-      x86_64-darwin = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
+      # x86_64-linux = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
+      # aarch64-linux = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
+      # x86_64-darwin = "sha256-QwkeGnutTVsm682CqxRtEd9rKUvN7zlAJcqkvAQYwao=";
     };
     linux = {
-      x86_64-linux = "sha256-0gIOwux3YBdmcXgwICr8dpftj1CauaBUX8Rt5GG0WSs=";
-      aarch64-linux = "sha256-drGHsuJoOCLqrhVrXczqJRCOtpeWVlqdWW0OSMS/l5M=";
-      x86_64-darwin = "sha256-0gIOwux3YBdmcXgwICr8dpftj1CauaBUX8Rt5GG0WSs=";
+      x86_64-linux = "sha256-osmqqm9y261qTQEg4ponQlqub5PtEOaJ1npaL0ZDEog=";
+      # aarch64-linux = "";
+      # x86_64-darwin = "";
     };
     macos = {
-      x86_64-linux = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
-      aarch64-linux = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
-      x86_64-darwin = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
+      # x86_64-linux = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
+      # aarch64-linux = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
+      # x86_64-darwin = "sha256-9WqCJQ37mcGc5tzfqQoY5CqHWHGTizjXf9p73bdnNWc=";
     };
     universal = {
-      x86_64-linux = "sha256-wATt1UPjo/fh7RFO1vvcUAdo0dMAaaOUIuzYodsM0v0=";
-      aarch64-linux = "sha256-Z9bszNaIpCccG7OfvE5WFsw36dITiyCQAZ6p29+Yq68=";
-      x86_64-darwin = "sha256-qN5bAXRfQ78TWF3FLBIxWzUB5y5OrZVQTEilY5J/+2k=";
+      x86_64-linux = "sha256-w+nQUeit0CJejQKPY7/ZwpKWvb2owewH+FcTy+wdGY8=";
+      # aarch64-linux = "sha256-Z9bszNaIpCccG7OfvE5WFsw36dITiyCQAZ6p29+Yq68=";
+      # x86_64-darwin = "sha256-qN5bAXRfQ78TWF3FLBIxWzUB5y5OrZVQTEilY5J/+2k=";
     };
     web = {
-      x86_64-linux = "sha256-DVXJOOFxv7tKt3d0NaYMexkphEcr7+gDFV67I6iAYa0=";
-      aarch64-linux = "sha256-DVXJOOFxv7tKt3d0NaYMexkphEcr7+gDFV67I6iAYa0=";
-      x86_64-darwin = "sha256-DVXJOOFxv7tKt3d0NaYMexkphEcr7+gDFV67I6iAYa0=";
+      x86_64-linux = "sha256-TOmro8ugInKec/mRhpAs8FYonmHNKFZmX/xZYFyslI0=";
+      # aarch64-linux = "sha256-DVXJOOFxv7tKt3d0NaYMexkphEcr7+gDFV67I6iAYa0=";
+      # x86_64-darwin = "sha256-DVXJOOFxv7tKt3d0NaYMexkphEcr7+gDFV67I6iAYa0=";
     };
     windows = {
-      x86_64-linux = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
-      aarch64-linux = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
-      x86_64-darwin = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
+      # x86_64-linux = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
+      # aarch64-linux = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
+      # x86_64-darwin = "sha256-s8fJtwQkuZaGXr6vrPiKfpwP/NfewbETwyp9ERGqHYI=";
     };
   };
 }
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index f9c0320edec8..171412b7f7db 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -65,20 +65,20 @@ let
 in
 {
   inherit wrapFlutter;
-  stable = mkFlutter {
-    version = "3.13.8";
-    engineVersion = "767d8c75e898091b925519803830fc2721658d07";
-    dartVersion = "3.1.4";
-    dartHash = {
-      x86_64-linux = "sha256-42wrqzjRcFDWw2aEY6+/faX+QE9PA8FmRWP4M/NkgBE=";
-      aarch64-linux = "sha256-/tWWWwTOgXHbwzotc7ZDDZa8+cbX6NODGYrjLK9gPPg=";
-      x86_64-darwin = "sha256-BchKowKd6BscVuk/dXibcQzdFkW9//GDfll77mHEI4M=";
-      aarch64-darwin = "sha256-9yrx09vYrOTmdqkfJI7mfh7DI1/rg67tPlf82m5+iKI=";
-    };
-    flutterHash = "sha256-00G030FvZZTsdf9ruFs9jdIHcC5h+xpp4NlmL64qVZA=";
-    patches = flutter3Patches;
-    pubspecLockFile = ./lockfiles/stable/pubspec.lock;
-    vendorHash = "sha256-lsFOvvmhszBcFb9XvabpqfL2Ek4wjhmB0OrcWUOURFQ=";
-    depsListFile = ./lockfiles/stable/deps.json;
+  stable =  mkFlutter {
+  version = "3.16.5";
+  engineVersion = "3f3e560236539b7e2702f5ac790b2a4691b32d49";
+  dartVersion = "3.2.3";
+  dartHash = {
+    "x86_64-linux" = "sha256-mPR7HS8GdJD37FmBPYoFPUo+jHlSVz2epzYu1dX4WmA=";
+    "aarch64-linux" = "sha256-2Qa+VVbV5vdcuKn75+2Xkk9vQ0ycBVv+mRjSnMJTB8o=";
+    "x86_64-darwin" = "sha256-KU1/2wLOIIsb6K4wFy4/4sxTc0oYVSgZWa4Mi01cr/Y=";
+    "aarch64-darwin" = "sha256-Y2lBBAATz46PI+bJ3LUSOLQA7LVITNAd/Ti+jz048cw=";
   };
+  flutterHash = "sha256-uPCoOWv3Esl01mq39GIQtIF+lF1/98jm9JJod6Zaivs=";
+  patches = flutter3Patches;
+  pubspecLockFile = ./lockfiles/stable/pubspec.lock;
+  vendorHash = "sha256-5LcMB7jh+BEllC2lDlHlA+xcTiFT+o2QS11c1wFX7Cw=";
+  depsListFile = ./lockfiles/stable/deps.json;
+};
 }
diff --git a/pkgs/development/compilers/flutter/lockfiles/stable/deps.json b/pkgs/development/compilers/flutter/lockfiles/stable/deps.json
index 30924f7d513b..e50376c783b5 100644
--- a/pkgs/development/compilers/flutter/lockfiles/stable/deps.json
+++ b/pkgs/development/compilers/flutter/lockfiles/stable/deps.json
@@ -47,6 +47,10 @@
       "convert",
       "async",
       "unified_analytics",
+      "cli_config",
+      "graphs",
+      "native_assets_builder",
+      "native_assets_cli",
       "test_api",
       "test_core",
       "vm_service",
@@ -82,6 +86,7 @@
       "term_glyph",
       "typed_data",
       "watcher",
+      "yaml_edit",
       "collection",
       "file_testing",
       "pubspec_parse",
@@ -93,7 +98,7 @@
   },
   {
     "name": "test",
-    "version": "1.24.3",
+    "version": "1.24.6",
     "kind": "dev",
     "source": "hosted",
     "dependencies": [
@@ -105,6 +110,7 @@
       "http_multi_server",
       "io",
       "js",
+      "matcher",
       "node_preamble",
       "package_config",
       "path",
@@ -116,52 +122,25 @@
       "source_span",
       "stack_trace",
       "stream_channel",
+      "test_api",
+      "test_core",
       "typed_data",
       "web_socket_channel",
       "webkit_inspection_protocol",
-      "yaml",
-      "test_api",
-      "test_core",
-      "matcher"
-    ]
-  },
-  {
-    "name": "matcher",
-    "version": "0.12.16",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "async",
-      "meta",
-      "stack_trace",
-      "term_glyph",
-      "test_api"
+      "yaml"
     ]
   },
   {
-    "name": "test_api",
-    "version": "0.6.0",
+    "name": "yaml",
+    "version": "3.1.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
-      "async",
-      "boolean_selector",
       "collection",
-      "meta",
       "source_span",
-      "stack_trace",
-      "stream_channel",
-      "string_scanner",
-      "term_glyph"
+      "string_scanner"
     ]
   },
-  {
-    "name": "term_glyph",
-    "version": "1.2.1",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": []
-  },
   {
     "name": "string_scanner",
     "version": "1.2.0",
@@ -182,6 +161,13 @@
       "term_glyph"
     ]
   },
+  {
+    "name": "term_glyph",
+    "version": "1.2.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": []
+  },
   {
     "name": "path",
     "version": "1.8.3",
@@ -191,14 +177,41 @@
   },
   {
     "name": "collection",
-    "version": "1.17.2",
+    "version": "1.18.0",
     "kind": "dev",
     "source": "hosted",
     "dependencies": []
   },
+  {
+    "name": "webkit_inspection_protocol",
+    "version": "1.2.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "logging"
+    ]
+  },
+  {
+    "name": "logging",
+    "version": "1.2.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": []
+  },
+  {
+    "name": "web_socket_channel",
+    "version": "2.4.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "async",
+      "crypto",
+      "stream_channel"
+    ]
+  },
   {
     "name": "stream_channel",
-    "version": "2.1.1",
+    "version": "2.1.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -217,39 +230,38 @@
   },
   {
     "name": "meta",
-    "version": "1.9.1",
+    "version": "1.10.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
   },
   {
-    "name": "stack_trace",
-    "version": "1.11.0",
+    "name": "crypto",
+    "version": "3.0.3",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
-      "path"
+      "typed_data"
     ]
   },
   {
-    "name": "boolean_selector",
-    "version": "2.1.1",
+    "name": "typed_data",
+    "version": "1.3.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
-      "source_span",
-      "string_scanner"
+      "collection"
     ]
   },
   {
     "name": "test_core",
-    "version": "0.5.3",
+    "version": "0.5.6",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "analyzer",
-      "async",
       "args",
+      "async",
       "boolean_selector",
       "collection",
       "coverage",
@@ -265,28 +277,53 @@
       "source_span",
       "stack_trace",
       "stream_channel",
+      "test_api",
       "vm_service",
-      "yaml",
-      "test_api"
+      "yaml"
     ]
   },
   {
-    "name": "yaml",
-    "version": "3.1.2",
+    "name": "vm_service",
+    "version": "11.10.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": []
+  },
+  {
+    "name": "test_api",
+    "version": "0.6.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
+      "async",
+      "boolean_selector",
       "collection",
+      "meta",
       "source_span",
-      "string_scanner"
+      "stack_trace",
+      "stream_channel",
+      "string_scanner",
+      "term_glyph"
     ]
   },
   {
-    "name": "vm_service",
-    "version": "11.7.1",
+    "name": "stack_trace",
+    "version": "1.11.1",
     "kind": "direct",
     "source": "hosted",
-    "dependencies": []
+    "dependencies": [
+      "path"
+    ]
+  },
+  {
+    "name": "boolean_selector",
+    "version": "2.1.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "source_span",
+      "string_scanner"
+    ]
   },
   {
     "name": "source_maps",
@@ -386,13 +423,6 @@
       "vm_service"
     ]
   },
-  {
-    "name": "logging",
-    "version": "1.2.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": []
-  },
   {
     "name": "args",
     "version": "2.4.2",
@@ -402,7 +432,7 @@
   },
   {
     "name": "analyzer",
-    "version": "5.13.0",
+    "version": "6.2.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -440,24 +470,6 @@
       "meta"
     ]
   },
-  {
-    "name": "crypto",
-    "version": "3.0.3",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "typed_data"
-    ]
-  },
-  {
-    "name": "typed_data",
-    "version": "1.3.2",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "collection"
-    ]
-  },
   {
     "name": "convert",
     "version": "3.1.1",
@@ -469,33 +481,13 @@
   },
   {
     "name": "_fe_analyzer_shared",
-    "version": "61.0.0",
+    "version": "64.0.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
       "meta"
     ]
   },
-  {
-    "name": "webkit_inspection_protocol",
-    "version": "1.2.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "logging"
-    ]
-  },
-  {
-    "name": "web_socket_channel",
-    "version": "2.4.0",
-    "kind": "direct",
-    "source": "hosted",
-    "dependencies": [
-      "async",
-      "crypto",
-      "stream_channel"
-    ]
-  },
   {
     "name": "shelf_web_socket",
     "version": "1.0.4",
@@ -571,6 +563,19 @@
     "source": "hosted",
     "dependencies": []
   },
+  {
+    "name": "matcher",
+    "version": "0.12.16",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "async",
+      "meta",
+      "stack_trace",
+      "term_glyph",
+      "test_api"
+    ]
+  },
   {
     "name": "js",
     "version": "0.6.7",
@@ -631,6 +636,18 @@
       "test"
     ]
   },
+  {
+    "name": "yaml_edit",
+    "version": "2.1.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "collection",
+      "meta",
+      "source_span",
+      "yaml"
+    ]
+  },
   {
     "name": "sync_http",
     "version": "0.3.1",
@@ -677,14 +694,14 @@
   },
   {
     "name": "platform",
-    "version": "3.1.0",
+    "version": "3.1.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
   },
   {
     "name": "petitparser",
-    "version": "5.4.0",
+    "version": "6.0.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -710,15 +727,18 @@
   },
   {
     "name": "devtools_shared",
-    "version": "2.24.0",
+    "version": "2.26.1",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
+      "collection",
       "path",
       "shelf",
       "usage",
       "vm_service",
-      "webkit_inspection_protocol"
+      "webkit_inspection_protocol",
+      "yaml",
+      "yaml_edit"
     ]
   },
   {
@@ -733,7 +753,7 @@
   },
   {
     "name": "dds_service_extensions",
-    "version": "1.5.0",
+    "version": "1.6.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -744,7 +764,7 @@
   },
   {
     "name": "dap",
-    "version": "1.0.0",
+    "version": "1.1.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
@@ -767,7 +787,7 @@
   },
   {
     "name": "built_value",
-    "version": "8.6.1",
+    "version": "8.6.3",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -786,14 +806,59 @@
   },
   {
     "name": "standard_message_codec",
-    "version": "0.0.1+3",
+    "version": "0.0.1+4",
     "kind": "direct",
     "source": "hosted",
     "dependencies": []
   },
+  {
+    "name": "native_assets_cli",
+    "version": "0.2.0",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "cli_config",
+      "collection",
+      "crypto",
+      "pub_semver",
+      "yaml",
+      "yaml_edit"
+    ]
+  },
+  {
+    "name": "cli_config",
+    "version": "0.1.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "args",
+      "yaml"
+    ]
+  },
+  {
+    "name": "native_assets_builder",
+    "version": "0.2.3",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "graphs",
+      "logging",
+      "native_assets_cli",
+      "package_config"
+    ]
+  },
+  {
+    "name": "graphs",
+    "version": "2.3.1",
+    "kind": "direct",
+    "source": "hosted",
+    "dependencies": [
+      "collection"
+    ]
+  },
   {
     "name": "unified_analytics",
-    "version": "2.0.0",
+    "version": "4.0.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -848,7 +913,7 @@
   },
   {
     "name": "xml",
-    "version": "6.3.0",
+    "version": "6.4.2",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -899,7 +964,7 @@
   },
   {
     "name": "multicast_dns",
-    "version": "0.3.2+3",
+    "version": "0.3.2+4",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -936,7 +1001,7 @@
   },
   {
     "name": "dwds",
-    "version": "19.0.1+1",
+    "version": "21.0.0",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -971,7 +1036,7 @@
   },
   {
     "name": "dds",
-    "version": "2.9.0+hotfix",
+    "version": "2.9.5",
     "kind": "direct",
     "source": "hosted",
     "dependencies": [
@@ -985,6 +1050,7 @@
       "http_multi_server",
       "json_rpc_2",
       "meta",
+      "mime",
       "path",
       "shelf_proxy",
       "shelf_static",
@@ -1017,4 +1083,4 @@
       "path"
     ]
   }
-]
+]
\ No newline at end of file
