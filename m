From: "Robert Roland" <rob@retronauts.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing include for libxml2 to gnucobol
Date: Wed, 08 Jan 2025 23:31:10 +0000
Message-ID: <372242.patch.4edbc7c9b3c0@nixpkgs.nixlore.dev>
In-Reply-To: <372242@nixpkgs.nixlore.dev>
References: <372242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372242/commits/4edbc7c9b3c03df6403b8b5f1ddf2cb688b45889
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compilation error:

    error: implicit declaration of function 'xmlCleanupParser'

(cherry picked from commit 5f224ecea266a3c04717d512fee2bd851ef69084)
---
 .../gn/gnucobol/fix-libxml2-include.patch        | 16 ++++++++++++++++
 pkgs/by-name/gn/gnucobol/package.nix             |  4 ++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnucobol/fix-libxml2-include.patch

diff --git a/pkgs/by-name/gn/gnucobol/fix-libxml2-include.patch b/pkgs/by-name/gn/gnucobol/fix-libxml2-include.patch
new file mode 100644
index 000000000000..5e43ddc96961
--- /dev/null
+++ b/pkgs/by-name/gn/gnucobol/fix-libxml2-include.patch
@@ -0,0 +1,16 @@
+libcob: Fix include for xmlCleanupParser
+
+common.c uses xmlCleanupParser, which is defined in libxml/parser.h.
+---
+
+--- a/libcob/common.c	2025-01-01 03:03:49.762316279 +0100
++++ b/libcob/common.c	2025-01-01 03:01:56.632597306 +0100
+@@ -136,6 +136,7 @@
+ #if defined (WITH_XML2)
+ #include <libxml/xmlversion.h>
+ #include <libxml/xmlwriter.h>
++#include <libxml/parser.h>
+ #endif
+ 
+ #if defined (WITH_CJSON)
+
diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index 75341f91bbb9..ef165c8e45f7 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -63,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   # XXX: Without this, we get a cycle between bin and dev
   propagatedBuildOutputs = [ ];
 
+  patches = [
+    ./fix-libxml2-include.patch
+  ];
+
   # Skips a broken test
   postPatch = ''
     sed -i '/^AT_CHECK.*crud\.cob/i AT_SKIP_IF([true])' tests/testsuite.src/listings.at
