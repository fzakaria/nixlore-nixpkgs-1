From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipses.plugins: remove __attrsFailEvaluation
Date: Mon, 01 Jul 2024 18:08:15 +0000
Message-ID: <323865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323865
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The test (`nix-build pkgs/test/release/default.nix`) continues to pass without this preventative measure.

This line was added in https://github.com/NixOS/nixpkgs/pull/269356.

New paths:

```diff
--- /dev/fd/63	2024-07-01 11:06:41.135488587 -0700
+++ /dev/fd/62	2024-07-01 11:06:41.136488595 -0700
@@ -7129,8 +7129,38 @@
   "eclipses.eclipse-platform",
   "eclipses.eclipse-rcp",
   "eclipses.eclipse-scala-sdk",
   "eclipses.eclipse-sdk",
+  "eclipses.plugins.acejump",
+  "eclipses.plugins.ansi-econsole",
+  "eclipses.plugins.antlr-runtime_4_5",
+  "eclipses.plugins.antlr-runtime_4_7",
+  "eclipses.plugins.anyedittools",
+  "eclipses.plugins.autodetect-encoding",
+  "eclipses.plugins.bytecode-outline",
+  "eclipses.plugins.cdt",
+  "eclipses.plugins.checkstyle",
+  "eclipses.plugins.color-theme",
+  "eclipses.plugins.cup",
+  "eclipses.plugins.drools",
+  "eclipses.plugins.eclemma",
+  "eclipses.plugins.embed-cdt",
+  "eclipses.plugins.findbugs",
+  "eclipses.plugins.freemarker",
+  "eclipses.plugins.gnuarmeclipse",
+  "eclipses.plugins.ivy",
+  "eclipses.plugins.ivyant",
+  "eclipses.plugins.ivyde",
+  "eclipses.plugins.ivyderv",
+  "eclipses.plugins.jdt-codemining",
+  "eclipses.plugins.jsonedit",
+  "eclipses.plugins.rustdt",
+  "eclipses.plugins.scala",
+  "eclipses.plugins.spotbugs",
+  "eclipses.plugins.testng",
+  "eclipses.plugins.vrapper",
+  "eclipses.plugins.yedit",
+  "eclipses.plugins.zest",
   "ecm",
   "ecmtools",
   "ecopcr",
   "ecos",
```

## Things done

- [x] Tested, as applicable:
  - [x] `nix-build pkgs/test/release/default.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/323865
base-commit: 91e5a5aa19071a230ff058b31a41285fbb16281b
