From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "treewide: format all inactive Nix files" for changedetection-io Commit d9d87c51960050e89c79e4025082ed965e770d68
Date: Sat, 04 Jan 2025 11:40:55 +0000
Message-ID: <370831.patch.6a4e3039d2da@nixpkgs.nixlore.dev>
In-Reply-To: <370831@nixpkgs.nixlore.dev>
References: <370831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370831/commits/6a4e3039d2da35e1d47d6d246b1bb1fe29b87682
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ch/changedetection-io/package.nix | 92 +++++++++----------
 1 file changed, 44 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index b134024184b7..b5a13a11a1ec 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -1,7 +1,6 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
+{ lib
+, fetchFromGitHub
+, python3
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -18,50 +17,47 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      apprise
-      beautifulsoup4
-      brotli
-      babel
-      chardet
-      cryptography
-      dnspython
-      elementpath
-      eventlet
-      feedgen
-      flask
-      flask-compress
-      flask-cors
-      flask-expects-json
-      flask-login
-      flask-paginate
-      flask-restful
-      flask-wtf
-      greenlet
-      inscriptis
-      jinja2
-      jinja2-time
-      jsonpath-ng
-      jq
-      loguru
-      lxml
-      paho-mqtt
-      playwright
-      pyee
-      pyppeteer
-      pytz
-      requests
-      selenium
-      setuptools
-      timeago
-      urllib3
-      validators
-      werkzeug
-      wtforms
-    ]
-    ++ requests.optional-dependencies.socks;
+  propagatedBuildInputs = with python3.pkgs; [
+    apprise
+    beautifulsoup4
+    brotli
+    babel
+    chardet
+    cryptography
+    dnspython
+    elementpath
+    eventlet
+    feedgen
+    flask
+    flask-compress
+    flask-cors
+    flask-expects-json
+    flask-login
+    flask-paginate
+    flask-restful
+    flask-wtf
+    greenlet
+    inscriptis
+    jinja2
+    jinja2-time
+    jsonpath-ng
+    jq
+    loguru
+    lxml
+    paho-mqtt
+    playwright
+    pyee
+    pyppeteer
+    pytz
+    requests
+    selenium
+    setuptools
+    timeago
+    urllib3
+    validators
+    werkzeug
+    wtforms
+  ] ++ requests.optional-dependencies.socks;
 
   # tests can currently not be run in one pytest invocation and without docker
   doCheck = false;
