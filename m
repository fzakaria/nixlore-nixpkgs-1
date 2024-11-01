From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages: use better SCRIPT_DIR detection in update scripts
Date: Fri, 01 Nov 2024 01:57:33 +0000
Message-ID: <352766.patch.400903ea02d0@nixpkgs.nixlore.dev>
In-Reply-To: <352766@nixpkgs.nixlore.dev>
References: <352766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352766/commits/400903ea02d06bd78a2c4633a42dc9b912307a0d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/elisp-packages/update     | 8 +++++---
 .../editors/emacs/elisp-packages/update-manual            | 6 ++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update b/pkgs/applications/editors/emacs/elisp-packages/update
index 02701fb546d9..e9f649c8aa50 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update
+++ b/pkgs/applications/editors/emacs/elisp-packages/update
@@ -1,10 +1,12 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
-cd "$SCRIPT_DIR"
+# Classic "where I am" block
+# https://www.binaryphile.com/bash/2020/01/12/determining-the-location-of-your-script-in-bash.html
+SCRIPT_DIR=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+cd "${SCRIPT_DIR}"
 
 ./update-from-overlay
 
 ./update-manual
-git commit -m "emacs.pkgs.manualPackages: $(date --iso)" -- .
+git commit -m "emacsPackages.manualPackages: updated at $(date --iso) (non-interactively)" -- .
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-manual b/pkgs/applications/editors/emacs/elisp-packages/update-manual
index 3b199eecc3d2..1a83f14b7b74 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-manual
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-manual
@@ -1,7 +1,9 @@
 #!/usr/bin/env bash
 set -euo pipefail
 
-SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
-cd "$SCRIPT_DIR"
+# Classic "where I am" block
+# https://www.binaryphile.com/bash/2020/01/12/determining-the-location-of-your-script-in-bash.html
+SCRIPT_DIR=$(cd $(dirname ${BASH_SOURCE[0]}); cd -P $(dirname $(readlink ${BASH_SOURCE[0]} || echo .)); pwd)
+cd "${SCRIPT_DIR}"
 
 nix-build --no-out-link update-manual.nix | xargs -n 1 -P $(nproc) bash -c
