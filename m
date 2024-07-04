From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] javaPackages.compiler.adoptopenjdk: all attrsets evaluate, so remove __attrsFailEvaluation
Date: Thu, 04 Jul 2024 21:29:23 +0000
Message-ID: <324680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324680
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- #324619

The test (`nix-build pkgs/test/release/default.nix`) continues to pass.

These lines were added in https://github.com/NixOS/nixpkgs/pull/269356.

New derivations reported:

```diff
--- /dev/fd/63	2024-07-04 14:26:57.697312468 -0700
+++ /dev/fd/62	2024-07-04 14:26:57.697312468 -0700
@@ -31717,8 +31717,34 @@
   "jasper",
   "java-language-server",
   "java-service-wrapper",
   "javaCup",
+  "javaPackages.compiler.adoptopenjdk-11.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-11.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-11.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-11.jre-openj9",
+  "javaPackages.compiler.adoptopenjdk-13.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-13.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-13.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-13.jre-openj9",
+  "javaPackages.compiler.adoptopenjdk-14.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-14.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-14.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-14.jre-openj9",
+  "javaPackages.compiler.adoptopenjdk-15.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-15.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-15.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-15.jre-openj9",
+  "javaPackages.compiler.adoptopenjdk-16.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-16.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-16.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-16.jre-openj9",
+  "javaPackages.compiler.adoptopenjdk-17.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-17.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-8.jdk-hotspot",
+  "javaPackages.compiler.adoptopenjdk-8.jdk-openj9",
+  "javaPackages.compiler.adoptopenjdk-8.jre-hotspot",
+  "javaPackages.compiler.adoptopenjdk-8.jre-openj9",
   "javaPackages.compiler.corretto11",
   "javaPackages.compiler.corretto17",
   "javaPackages.compiler.corretto19",
   "javaPackages.compiler.corretto21",
```

## Things done

- [x] Tested, as applicable:
  - [x] `nix-build pkgs/test/release/default.nix`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324680
base-commit: c96b150a8834b23574f57cc442b1b2331f144d76
