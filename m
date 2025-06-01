From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build error with current Qt6
Date: Sun, 01 Jun 2025 21:49:37 +0000
Message-ID: <413051.patch.6d7e0c086f46@nixpkgs.nixlore.dev>
In-Reply-To: <413051@nixpkgs.nixlore.dev>
References: <413051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413051/commits/6d7e0c086f4634900e9b9d49fcef421c54f8b220
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgbrd-grabber/fix-for-qt6.patch | 11 +++++++++++
 pkgs/by-name/im/imgbrd-grabber/package.nix       |  4 ++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/im/imgbrd-grabber/fix-for-qt6.patch

diff --git a/pkgs/by-name/im/imgbrd-grabber/fix-for-qt6.patch b/pkgs/by-name/im/imgbrd-grabber/fix-for-qt6.patch
new file mode 100644
index 000000000000..b2a9e3542e4d
--- /dev/null
+++ b/pkgs/by-name/im/imgbrd-grabber/fix-for-qt6.patch
@@ -0,0 +1,11 @@
+diffsrc/cli/vendor/qcommandlinecommandparser/qcommandlinecommandparser.cpp b/src/cli/vendor/qcommandlinecommandparser/qcommandlinecommandparser.cpp
+index 0742cac1..da820e94 100644
+--- src/cli/vendor/qcommandlinecommandparser/qcommandlinecommandparser.cpp
++++ src/cli/vendor/qcommandlinecommandparser/qcommandlinecommandparser.cpp
+@@ -1,5 +1,6 @@
+ #include "qcommandlinecommandparser.h"
+ #include <QString>
++#include <QDebug>
+ #include "vendor.h"
+
+ Q_CORE_EXPORT void qt_call_post_routines();
diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
index 6e4646c1afc7..4848228f2c95 100644
--- a/pkgs/by-name/im/imgbrd-grabber/package.nix
+++ b/pkgs/by-name/im/imgbrd-grabber/package.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs ../scripts/package.sh
   '';
 
+  patches = [
+    ./fix-for-qt6.patch
+  ];
+
   postPatch = ''
 
     # ensure the script uses the rsync package from nixpkgs
