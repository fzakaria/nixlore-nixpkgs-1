From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc: add a jupyter section
Date: Tue, 02 Jan 2024 17:26:00 +0000
Message-ID: <278315.patch.ff1bd4acae2d@nixpkgs.nixlore.dev>
In-Reply-To: <278315@nixpkgs.nixlore.dev>
References: <278315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278315/commits/ff1bd4acae2d4d3d72779da98e66e90a0ded573c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we have many kernels available and nixpkgs should be a good way to
configure software as complex as jupyter.
Right now our API is not straightforward and thus needs documenting.
This is not the final doc, it's an initial PR to bootstrap the effort
and refine the nixpkgs API for jupyter.

future work: document how to wrap jupyter-notebook
---
 doc/packages/index.md           |  1 +
 doc/packages/jupyter.section.md | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 doc/packages/jupyter.section.md

diff --git a/doc/packages/index.md b/doc/packages/index.md
index 1f45018ffc4a..3b50f72f9b9f 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -13,6 +13,7 @@ firefox.section.md
 fish.section.md
 fuse.section.md
 ibus.section.md
+jupyter.section.md
 kakoune.section.md
 linux.section.md
 locales.section.md
diff --git a/doc/packages/jupyter.section.md b/doc/packages/jupyter.section.md
new file mode 100644
index 000000000000..562a356d9e5a
--- /dev/null
+++ b/doc/packages/jupyter.section.md
@@ -0,0 +1,32 @@
+# jupyter {#sec-jupyter}
+
+Jupyter has different frontends that can be configured: jupyter-console and
+jupyter-notebook. The approach is the same:
+1. create a folder that contains all the jupyter kernels
+2. wrap the executables
+
+```nix
+let
+  definitions = {
+      python = jupyterLib.mkKernelFromPythonEnv (python3.withPackages(ps: [
+      ps.numpy ]);
+      haskell = jupyterLib.mkKernelFromHaskellEnv (pkgs.haskellPackages.ghcWithPackages(hs: [ hs.aeson
+      ]);
+      # ... and all other kernels you are interested in
+  };
+  myKernels = jupyter-kernel.create {
+    inherit definitions;
+  };
+in
+  # pseudocode, real code in next sections
+  jupyter frontend wrapped with JUPYTER_PATH=myKernels
+```
+
+
+## How to run jupyter-console with arbitrary kernels ? {#sec-jupyter-console}
+
+```nix
+myJupyterConsole = jupyter-console.mkConsole {
+  inherit definitions;
+}
+```
