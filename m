From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5: dumpVars in the hook for debugging
Date: Sun, 26 May 2024 01:21:28 +0000
Message-ID: <314725.patch.01d86aa0e8f7@nixpkgs.nixlore.dev>
In-Reply-To: <314725@nixpkgs.nixlore.dev>
References: <314725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314725/commits/01d86aa0e8f7946e06e33b72f693523093401136
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1b57d676e1fc..1f28dc878757 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -1,4 +1,9 @@
 if [[ -n "${__nix_qtbase-}" ]]; then
+    # This check comes before dumpVars is defined
+    # TODO: Maybe move dumpVars up in setup.sh
+    if [ "${noDumpEnvVars:-0}" != 1 ]; then
+        export 2>/dev/null >| "$NIX_BUILD_TOP/env-vars" || true
+    fi
     # Throw an error if a different version of Qt was already set up.
     if [[ "$__nix_qtbase" != "@dev@" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
