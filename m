From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] elisp packages: update-from-overlay.nix3.sh, a flakey thin wrapper
Date: Wed, 22 May 2024 23:47:02 +0000
Message-ID: <313832.patch.797283d64fcf@nixpkgs.nixlore.dev>
In-Reply-To: <313832@nixpkgs.nixlore.dev>
References: <313832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313832/commits/797283d64fcf48ddf3bbe480305f6200f62eef6a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/update-from-overlay.flake.sh    | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.flake.sh

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.flake.sh b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.flake.sh
new file mode 100755
index 000000000000..6f8e4d058c73
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.flake.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix
+#! nix shell nixpkgs#bash nixpkgs#curl nixpkgs#nix nixpkgs#coreutils --command bash
+set -xeuo pipefail
+
+# Since flakes are not stable yet, we can't suppose everyone is using them.
+# Therefore, the original ./update-from-overlay should not be modified.
+# So, let's create a wrapper!
+
+source ./update-from-overlay
