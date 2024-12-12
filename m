From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.pyqt6-webengine: add patch fixing missing include
Date: Thu, 12 Dec 2024 22:08:01 +0000
Message-ID: <364735.patch.98fd5e4540f0@nixpkgs.nixlore.dev>
In-Reply-To: <364735@nixpkgs.nixlore.dev>
References: <364735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364735/commits/98fd5e4540f083b92e385db1cb16cdfdad2443eb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqt6-webengine/default.nix       |  4 ++++
 .../python-modules/pyqt6-webengine/qvariant.patch    | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqt6-webengine/qvariant.patch

diff --git a/pkgs/development/python-modules/pyqt6-webengine/default.nix b/pkgs/development/python-modules/pyqt6-webengine/default.nix
index be38e6c78f35..4f410a23626f 100644
--- a/pkgs/development/python-modules/pyqt6-webengine/default.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
     hash = "sha256-ZARepiK2pBiCwrGPVa6XFLhmCs/walTpEOtygiwvP/I=";
   };
 
+  patches = [
+    ./qvariant.patch
+  ];
+
   # fix include path and increase verbosity
   postPatch = ''
     sed -i \
diff --git a/pkgs/development/python-modules/pyqt6-webengine/qvariant.patch b/pkgs/development/python-modules/pyqt6-webengine/qvariant.patch
new file mode 100644
index 000000000000..b964a1e1cf2f
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt6-webengine/qvariant.patch
@@ -0,0 +1,12 @@
+diff --git a/sip/QtWebEngineCore/qwebengineframe.sip b/sip/QtWebEngineCore/qwebengineframe.sip
+index d5420e6..5a29f29 100644
+--- a/sip/QtWebEngineCore/qwebengineframe.sip
++++ b/sip/QtWebEngineCore/qwebengineframe.sip
+@@ -26,6 +26,7 @@ class QWebEngineFrame /NoDefaultCtors/
+ {
+ %TypeHeaderCode
+ #include <qwebengineframe.h>
++#include <QVariant>
+ %End
+ 
+ public:
