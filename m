From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs.pkgs: combine elpa-* and nongnu-* update scripts
Date: Fri, 25 Oct 2024 00:47:41 +0000
Message-ID: <351056.patch.4c9a7a648104@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056/commits/4c9a7a648104b6f519f8ebce979392f68da39d7d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are identical except for the parameters they use.
Let's merge them in a single script.

Now they can be called via `./update-package-sets <package sets>`.
---
 .../editors/emacs/elisp-packages/update-elpa  |  6 ---
 .../emacs/elisp-packages/update-elpa-devel    |  6 ---
 .../emacs/elisp-packages/update-nongnu        |  6 ---
 .../emacs/elisp-packages/update-nongnu-devel  |  6 ---
 .../emacs/elisp-packages/update-package-sets  | 54 +++++++++++++++++++
 5 files changed, 54 insertions(+), 24 deletions(-)
 delete mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-elpa
 delete mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel
 delete mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-nongnu
 delete mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-nongnu-devel
 create mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-package-sets

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-elpa b/pkgs/applications/editors/emacs/elisp-packages/update-elpa
deleted file mode 100755
index 6cf3bafd24e1..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/update-elpa
+++ /dev/null
@@ -1,6 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell --show-trace ./emacs2nix.nix -i bash
-
-output="elpa-generated.nix"
-elpa-packages.sh --names $EMACS2NIX/names.nix -o "$output"
-nixfmt "$output"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel b/pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel
deleted file mode 100755
index 356d93167af8..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel
+++ /dev/null
@@ -1,6 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell --show-trace ./emacs2nix.nix -i bash
-
-output="elpa-devel-generated.nix"
-elpa-devel-packages.sh --names $EMACS2NIX/names.nix -o "$output"
-nixfmt "$output"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu b/pkgs/applications/editors/emacs/elisp-packages/update-nongnu
deleted file mode 100755
index 9a4b20716c15..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu
+++ /dev/null
@@ -1,6 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell --show-trace ./emacs2nix.nix -i bash
-
-output="nongnu-generated.nix"
-nongnu-packages.sh --names $EMACS2NIX/names.nix -o "$output"
-nixfmt "$output"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu-devel b/pkgs/applications/editors/emacs/elisp-packages/update-nongnu-devel
deleted file mode 100755
index a1f5f950d438..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/update-nongnu-devel
+++ /dev/null
@@ -1,6 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell --show-trace ./emacs2nix.nix -i bash
-
-output="nongnu-devel-generated.nix"
-nongnu-devel-packages.sh --names $EMACS2NIX/names.nix -o "$output"
-nixfmt "$output"
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-package-sets b/pkgs/applications/editors/emacs/elisp-packages/update-package-sets
new file mode 100755
index 000000000000..299ac414919a
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-package-sets
@@ -0,0 +1,54 @@
+#! /usr/bin/env nix-shell
+#! nix-shell --show-trace ./emacs2nix.nix -i bash
+
+usage(){
+    cat<<-EOF
+Usage: update-package-sets args
+args can be at least one from: elpa-devel, elpa, nongnu-devel, nongnu.
+EOF
+}
+
+update_set(){
+    local PKGSET="$1"
+
+    local output="${PKGSET}-generated.nix"
+    local script="${PKGSET}-packages.sh"
+
+    eval "${script} --names ${EMACS2NIX}/names.nix -o ${output}"
+    nixfmt "${output}"
+}
+
+main(){
+    local SETS=( )
+
+    while (( $# )); do
+        case $1 in
+            "elpa-devel" | "elpa" | "nongnu-devel" | "nongnu")
+                # Do not include duplicates
+                if [[ ! ${SETS[@]} =~ $1 ]]; then
+                    SETS+=( "$1" )
+                fi
+                shift
+                ;;
+            "melpa" | "melpa-stable")
+                # Let's warn the user of the correct script and go on
+                echo "This script does not generate the MELPA package set."
+                echo "Use update-melpa script instead."
+                shift
+                ;;
+            *)
+                echo "Unknown package set: $1"
+                usage
+                exit 1
+                ;;
+        esac
+    done
+
+    for SET in "${SETS[@]}"; do
+        echo "${SET}: updating..."
+        update_set "${SET}"
+        echo "${SET}: updated"
+    done
+}
+
+main "$@"
