From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] build-support: add `tmpdirAsHomeHook` hook
Date: Wed, 18 Dec 2024 17:06:01 +0000
Message-ID: <366231.patch.757f17e781cd@nixpkgs.nixlore.dev>
In-Reply-To: <366231@nixpkgs.nixlore.dev>
References: <366231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366231/commits/757f17e781cdfd95eac65ce2139e5aaf08a966dc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/tmpdir-as-home.sh | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                  |  7 +++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/tmpdir-as-home.sh

diff --git a/pkgs/build-support/setup-hooks/tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/tmpdir-as-home.sh
new file mode 100644
index 000000000000..3530740cdba3
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/tmpdir-as-home.sh
@@ -0,0 +1,12 @@
+# shellcheck shell=bash
+# This setup hook set the HOME environment variable to a temporary directory.
+
+export HOME
+
+tmpdirAsHome () {
+    HOME=$(mktemp -d)
+    export HOME
+}
+
+# shellcheck disable=SC2154
+addEnvHooks "$targetOffset" tmpdirAsHome
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65f7d8f0fed5..fd2e7d30fab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -866,6 +866,13 @@ with pkgs;
     name = "setup-debug-info-dirs-hook";
   } ../build-support/setup-hooks/setup-debug-info-dirs.sh;
 
+  tmpdirAsHomeHook = callPackage (
+    { makeSetupHook }:
+    makeSetupHook {
+      name = "tmpdir-as-home-hook";
+    } ../build-support/setup-hooks/tmpdir-as-home.sh
+  ) { };
+
   useOldCXXAbi = makeSetupHook {
     name = "use-old-cxx-abi-hook";
   } ../build-support/setup-hooks/use-old-cxx-abi.sh;
