From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/haredo: add documentation
Date: Sat, 14 Sep 2024 17:35:28 +0000
Message-ID: <341886.patch.6157b42ca70b@nixpkgs.nixlore.dev>
In-Reply-To: <341886@nixpkgs.nixlore.dev>
References: <341886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341886/commits/6157b42ca70bacfc249988398a65272874d3fe49
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hook introduced in #269767 by @pbsds.

Part of #341479.
---
 doc/hooks/haredo.section.md | 29 +++++++++++++++++++++++++++++
 doc/hooks/index.md          |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 doc/hooks/haredo.section.md

diff --git a/doc/hooks/haredo.section.md b/doc/hooks/haredo.section.md
new file mode 100644
index 000000000000..e7ec269a7364
--- /dev/null
+++ b/doc/hooks/haredo.section.md
@@ -0,0 +1,29 @@
+# `haredo` {#haredo-hook}
+
+This hook uses [the `haredo` command runner](https://sr.ht/~autumnull/haredo/) to build, check, and install the package. It overrides `buildPhase`, `checkPhase`, and `installPhase` by default.
+
+The hook builds its targets in parallel if [`config.enableParallelBuilding`](#var-stdenv-enableParallelBuilding) is set to `true`.
+
+## `buildPhase` {#haredo-hook-buildPhase}
+
+This phase attempts to build the default target.
+
+[]{#haredo-hook-haredoBuildTargets} Targets can be explicitly set by adding a string to the `haredoBuildTargets` list.
+
+[]{#haredo-hook-dontUseHaredoBuild} This behavior can be disabled by setting `dontUseHaredoBuild` to `true`.
+
+## `checkPhase` {#haredo-hook-checkPhase}
+
+This phase searches for the `check.do` or `test.do` targets, running them if they exist.
+
+[]{#haredo-hook-haredoCheckTargets} Targets can be explicitly set by adding a string to the `haredoCheckTargets` list.
+
+[]{#haredo-hook-dontUseHaredoCheck} This behavior can be disabled by setting `dontUseHaredoCheck` to `true`.
+
+## `installPhase` {#haredo-hook-installPhase}
+
+This phase attempts to build the `install.do` target, if it exists.
+
+[]{#haredo-hook-haredoInstallTargets} Targets can be explicitly set by adding a string to the `haredoInstallTargets` list.
+
+[]{#haredo-hook-dontUseHaredoInstall} This behavior can be disabled by setting `dontUseHaredoInstall` to `true`.
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 42a6553344b2..e49f470fffea 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -15,6 +15,7 @@ cmake.section.md
 gdk-pixbuf.section.md
 ghc.section.md
 gnome.section.md
+haredo.section.md
 installShellFiles.section.md
 libiconv.section.md
 libxml2.section.md
