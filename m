From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] sourcehut.srht: 0.71.8 -> 0.76.1
Date: Sat, 17 May 2025 15:34:20 +0000
Message-ID: <408022.patch.00b283d297c6@nixpkgs.nixlore.dev>
In-Reply-To: <408022@nixpkgs.nixlore.dev>
References: <408022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408022/commits/00b283d297c62ac7cc254dc593f8377e6bf62c44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 522711a2c60ed67d33b67b36a574e0757fe8d8a5)
---
 .../version-management/sourcehut/core.nix     | 19 +++++++++++++------
 ...ocket-support-in-RedisQueueCollector.patch |  7 ++++---
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
index c8dc6e41ce9c..d600117e225f 100644
--- a/pkgs/applications/version-management/sourcehut/core.nix
+++ b/pkgs/applications/version-management/sourcehut/core.nix
@@ -24,12 +24,12 @@
   sassc,
   pythonOlder,
   minify,
-  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "srht";
-  version = "0.71.8";
+  version = "0.76.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "~sircmpwn";
     repo = "core.sr.ht";
     rev = version;
-    hash = "sha256-rDpm2HJOWScvIxOmHcat6y4CWdBE9T2gE/jZskYAFB0=";
+    hash = "sha256-lAN1JZXQuN2zxi/BdBtbNj52LPj9iYn0WB2OpyQcyuU=";
     fetchSubmodules = true;
   };
 
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
-    setuptools
+    setuptools-scm
   ];
 
   propagatedNativeBuildInputs = [
@@ -81,12 +81,19 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
-  PKGVER = version;
+  env = {
+    PREFIX = placeholder "out";
+    PKGVER = version;
+  };
+
+  postInstall = ''
+    make install
+  '';
 
   pythonImportsCheck = [ "srht" ];
 
   meta = with lib; {
-    homepage = "https://git.sr.ht/~sircmpwn/srht";
+    homepage = "https://git.sr.ht/~sircmpwn/core.sr.ht";
     description = "Core modules for sr.ht";
     license = licenses.bsd3;
     maintainers = with maintainers; [
diff --git a/pkgs/applications/version-management/sourcehut/patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch b/pkgs/applications/version-management/sourcehut/patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch
index 889331f3e07f..fb2c32033128 100644
--- a/pkgs/applications/version-management/sourcehut/patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch
+++ b/pkgs/applications/version-management/sourcehut/patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch
@@ -23,16 +23,17 @@ diff --git a/srht/metrics.py b/srht/metrics.py
 index 68caf8e..2df5777 100644
 --- a/srht/metrics.py
 +++ b/srht/metrics.py
-@@ -1,11 +1,12 @@
+@@ -1,12 +1,12 @@
  import time
 +from celery import Celery
  from prometheus_client.metrics_core import GaugeMetricFamily
- from redis import Redis, ResponseError
+ from redis import ResponseError
+-from srht.redis import from_url
  
  
  class RedisQueueCollector:
      def __init__(self, broker, name, documentation, queue_name="celery"):
--        self.redis = Redis.from_url(broker)
+-        self.redis = from_url(broker)
 +        self.redis = Celery("collector", broker=broker).connection_for_read().channel().client
          self.queue_name = queue_name
          self.name = name
