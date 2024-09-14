From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/just: add documentation
Date: Sat, 14 Sep 2024 16:14:02 +0000
Message-ID: <341871.patch.41b5974cb246@nixpkgs.nixlore.dev>
In-Reply-To: <341871@nixpkgs.nixlore.dev>
References: <341871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341871/commits/41b5974cb2469cdfc794160e6a6c9825b07b5bd8
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #247147

Part of #341479
---
 doc/hooks/index.md        |  1 +
 doc/hooks/just.section.md | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 doc/hooks/just.section.md

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 42a6553344b2..b7de239c8b97 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -16,6 +16,7 @@ gdk-pixbuf.section.md
 ghc.section.md
 gnome.section.md
 installShellFiles.section.md
+just.section.md
 libiconv.section.md
 libxml2.section.md
 meson.section.md
diff --git a/doc/hooks/just.section.md b/doc/hooks/just.section.md
new file mode 100644
index 000000000000..0eb4864ac74b
--- /dev/null
+++ b/doc/hooks/just.section.md
@@ -0,0 +1,23 @@
+# `just` {#just-hook}
+
+This setup hook attempts to use [the `just` command runner](https://just.systems/man/en/) to build, check, and install the package. The hook overrides `buildPhase`, `checkPhase`, and `installPhase` by default.
+
+[]{#just-hook-justFlags} The `justFlags` variable can be set to a list of strings to add additional flags passed to all invocations of `just`.
+
+## `buildPhase` {#just-hook-buildPhase}
+
+This phase attempts to invoke `just` with [the default recipe](https://just.systems/man/en/chapter_23.html).
+
+[]{#just-hook-dontUseJustBuild} This behavior can be disabled by setting `dontUseJustBuild` to `true`.
+
+## `checkPhase` {#just-hook-checkPhase}
+
+This phase attempts to invoke the `just test` recipe, if it is available. This can be overrided by setting `checkTarget` to a string.
+
+[]{#just-hook-dontUseJustCheck} This behavior can be disabled by setting `dontUseJustCheck` to `true`.
+
+## `installPhase` {#just-hook-installPhase}
+
+This phase attempts to invoke the `just install` recipe.
+
+[]{#just-hook-dontUseJustInstall} This behavior can be disabled by setting `dontUseJustInstall` to `true`.
