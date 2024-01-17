From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.xml2: fix build
Date: Wed, 17 Jan 2024 19:48:55 +0000
Message-ID: <281614.patch.86e4ddb2e43e@nixpkgs.nixlore.dev>
In-Reply-To: <281614@nixpkgs.nixlore.dev>
References: <281614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281614/commits/86e4ddb2e43ee1cdae3657526f073c16cf4805ba
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        |  1 +
 pkgs/development/r-modules/patches/xml2.patch | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/r-modules/patches/xml2.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0f766eac54ec..a671b3e1e9bb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -955,6 +955,7 @@ let
     });
 
     xml2 = old.xml2.overrideAttrs (attrs: {
+      patches = [ ./patches/xml2.patch ];
       preConfigure = ''
         export LIBXML_INCDIR=${pkgs.libxml2.dev}/include/libxml2
         patchShebangs configure
diff --git a/pkgs/development/r-modules/patches/xml2.patch b/pkgs/development/r-modules/patches/xml2.patch
new file mode 100644
index 000000000000..79ee1998f068
--- /dev/null
+++ b/pkgs/development/r-modules/patches/xml2.patch
@@ -0,0 +1,26 @@
+diff --git a/src/xml2_init.cpp b/src/xml2_init.cpp
+index b89c64a..146d802 100644
+--- a/src/xml2_init.cpp
++++ b/src/xml2_init.cpp
+@@ -10,7 +10,7 @@
+ #include <string>
+ #include "xml2_utils.h"
+ 
+-void handleStructuredError(void* userData, xmlError* error) {
++void handleStructuredError(void* userData, const xmlError* error) {
+ 
+   BEGIN_CPP
+   std::string message = std::string(error->message);
+diff --git a/src/xml2_schema.cpp b/src/xml2_schema.cpp
+index 345ca50..60b4463 100644
+--- a/src/xml2_schema.cpp
++++ b/src/xml2_schema.cpp
+@@ -9,7 +9,7 @@
+ #include "xml2_types.h"
+ #include "xml2_utils.h"
+ 
+-void handleSchemaError(void* userData, xmlError* error) {
++void handleSchemaError(void* userData, const xmlError* error) {
+   std::vector<std::string> * vec = (std::vector<std::string> *) userData;
+   std::string message = std::string(error->message);
+   message.resize(message.size() - 1);
