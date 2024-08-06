From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] installShellFiles: add new tests install-bin and install-bin-output
Date: Tue, 06 Aug 2024 00:49:19 +0000
Message-ID: <332612.patch.507416c3115e@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612/commits/507416c3115ee4b2c26b49ad4c1f2b2f014ef7ae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/install-bin-output.nix              | 31 +++++++++++++++++++
 .../installShellFiles/tests/install-bin.nix   | 21 +++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix
 create mode 100644 pkgs/by-name/in/installShellFiles/tests/install-bin.nix

diff --git a/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix b/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix
new file mode 100644
index 000000000000..900f1eaa7e71
--- /dev/null
+++ b/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  installShellFiles,
+  runCommandLocal,
+}:
+
+runCommandLocal "install-shell-files--install-bin-output"
+  {
+    outputs = [
+      "out"
+      "bin"
+    ];
+    nativeBuildInputs = [ installShellFiles ];
+    meta.platforms = lib.platforms.all;
+  }
+  ''
+    mkdir -p bin
+    echo "echo hello za warudo" > bin/hello
+    echo "echo amigo me gusta mucho" > bin/amigo
+
+    installBin bin/*
+
+    # assert it didn't go into $out
+    [[ ! -f $out/bin/amigo ]]
+    [[ ! -f $out/bin/hello ]]
+
+    cmp bin/amigo ''${!outputBin}/bin/amigo
+    cmp bin/hello ''${!outputBin}/bin/hello
+
+    touch $out
+  ''
diff --git a/pkgs/by-name/in/installShellFiles/tests/install-bin.nix b/pkgs/by-name/in/installShellFiles/tests/install-bin.nix
new file mode 100644
index 000000000000..ba00c59b21be
--- /dev/null
+++ b/pkgs/by-name/in/installShellFiles/tests/install-bin.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  installShellFiles,
+  runCommandLocal,
+}:
+
+runCommandLocal "install-shell-files--install-bin"
+  {
+    nativeBuildInputs = [ installShellFiles ];
+    meta.platforms = lib.platforms.all;
+  }
+  ''
+    mkdir -p bin
+    echo "echo hello za warudo" > bin/hello
+    echo "echo amigo me gusta mucho" > bin/amigo
+
+    installBin bin/*
+
+    cmp bin/amigo $out/bin/amigo
+    cmp bin/hello $out/bin/hello
+  ''
