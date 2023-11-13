From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] qt5.qmake: make it usable again for packages that pass file names in qmakeFlags
Date: Mon, 13 Nov 2023 22:01:18 +0000
Message-ID: <267311.patch.e04ba2746ca8@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/e04ba2746ca89ee7c9bfffd2fa609e781076bbb7
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but don't use __structuredAttrs
---
 pkgs/development/libraries/qt-5/hooks/qmake-hook.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
index 855efb5e6c0f..c0f2b3916b22 100644
--- a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
@@ -1,5 +1,15 @@
 . @fix_qmake_libtool@
 
+# Split qmakeFlags if it's not an array already (i.e. comes from a derivation
+# with __structuredAttrs disabled). This will be important later when we pass
+# it to qmake: qmakeFlags can contain file names and other options that must
+# be separate words in the command.
+local type=$(declare -p qmakeFlags)
+local typeArray='declare -a'
+if [[ "${type:0:${#typeArray}}" == "$typeArray" ]]; then
+    qmakeFlags=( ${qmakeFlags-} )
+fi
+
 qmakePrePhase() {
     # These flags must be added _before_ the flags specified in the derivation.
     prependToVar qmakeFlags \
