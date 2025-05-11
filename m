From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: use more robust directory detection in Bash scripts
Date: Sun, 11 May 2025 17:28:23 +0000
Message-ID: <406230.patch.1bd74837878f@nixpkgs.nixlore.dev>
In-Reply-To: <406230@nixpkgs.nixlore.dev>
References: <406230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406230/commits/1bd74837878f9e15c7ae1a992f6102a742ec89f0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/elisp-packages/update        | 5 +++--
 pkgs/applications/editors/emacs/elisp-packages/update-manual | 5 +++--
 pkgs/applications/editors/emacs/elisp-packages/update-melpa  | 4 ++--
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update b/pkgs/applications/editors/emacs/elisp-packages/update
index 02701fb546d9..ea5ae57b6f81 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update
+++ b/pkgs/applications/editors/emacs/elisp-packages/update
@@ -1,8 +1,9 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
-cd "$SCRIPT_DIR"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 ./update-from-overlay
 
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-manual b/pkgs/applications/editors/emacs/elisp-packages/update-manual
index 3b199eecc3d2..10dfa006ce25 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-manual
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-manual
@@ -1,7 +1,8 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
-cd "$SCRIPT_DIR"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)
+
+cd -- "${SCRIPT_DIRECTORY}"
 
 nix-build --no-out-link update-manual.nix | xargs -n 1 -P $(nproc) bash -c
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa b/pkgs/applications/editors/emacs/elisp-packages/update-melpa
index 5c636416a5e6..ffd6cc899a04 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-melpa
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-melpa
@@ -1,6 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell --show-trace ./updater-emacs.nix -i bash
 
-SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[@]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[@]}" || echo .)")"; pwd)
 
-exec emacs --fg-daemon=updater --quick -l $SCRIPT_DIR/update-melpa.el -f run-updater "$@"
+exec emacs --fg-daemon=updater --quick -l "${SCRIPT_DIRECTORY}"/update-melpa.el -f run-updater "$@"
