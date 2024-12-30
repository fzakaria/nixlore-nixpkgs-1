From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] collabora-online: fix build against poco-1.14
Date: Mon, 30 Dec 2024 06:28:39 +0000
Message-ID: <369312.patch.348ce3db620d@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312/commits/348ce3db620d8550346a7296d63b31fb93027d2d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some missing includes for collabora online to actually use
the poco-json library.

Upstream pull request at
https://github.com/CollaboraOnline/online/issues/11175
---
 .../add-missing-poco-includes.patch             | 17 +++++++++++++++++
 pkgs/by-name/co/collabora-online/package.nix    |  7 ++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/co/collabora-online/add-missing-poco-includes.patch

diff --git a/pkgs/by-name/co/collabora-online/add-missing-poco-includes.patch b/pkgs/by-name/co/collabora-online/add-missing-poco-includes.patch
new file mode 100644
index 000000000000..f1e79aea02b5
--- /dev/null
+++ b/pkgs/by-name/co/collabora-online/add-missing-poco-includes.patch
@@ -0,0 +1,17 @@
+diff --git a/common/JsonUtil.hpp b/common/JsonUtil.hpp
+index 564812e0e6..b7eb8fe0b4 100644
+--- a/common/JsonUtil.hpp
++++ b/common/JsonUtil.hpp
+@@ -23,6 +23,7 @@
+ #include <Poco/Dynamic/Var.h>
+ #include <Poco/JSON/Object.h>
+ #include <Poco/JSON/Parser.h>
++#include <Poco/JSON/JSONException.h>
+
+ namespace JsonUtil
+ {
+@@ -248,4 +249,3 @@ inline std::string escapeJSONValue(std::string val)
+ } // end namespace JsonUtil
+
+ /* vim:set shiftwidth=4 softtabstop=4 expandtab: */
+-
diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
index 62c33c455c32..1d867eb6f3ff 100644
--- a/pkgs/by-name/co/collabora-online/package.nix
+++ b/pkgs/by-name/co/collabora-online/package.nix
@@ -63,7 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-lokit-path=${libreoffice-collabora.src}/include"
   ];
 
-  patches = [ ./fix-file-server-regex.patch ];
+  patches = [
+    ./fix-file-server-regex.patch
+    # Work around missing includes in upstream
+    # https://github.com/CollaboraOnline/online/issues/11175
+    ./add-missing-poco-includes.patch
+  ];
 
   postPatch = ''
     cp ${./package-lock.json} ${finalAttrs.npmRoot}/package-lock.json
