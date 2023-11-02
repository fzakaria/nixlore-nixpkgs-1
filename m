From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: drop opentracing
Date: Thu, 02 Nov 2023 14:42:34 +0000
Message-ID: <265032.patch.d297c5a5d3e4@nixpkgs.nixlore.dev>
In-Reply-To: <265032@nixpkgs.nixlore.dev>
References: <265032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265032/commits/d297c5a5d3e49f2b613b4cd2d53ac5f2ef9ad546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://github.com/opentracing/specification/issues/163
---
 .../libraries/opentracing-cpp/default.nix     | 21 ---------
 .../python-modules/jaeger-client/default.nix  | 41 -----------------
 .../python-modules/opentracing/default.nix    | 44 -------------------
 3 files changed, 106 deletions(-)
 delete mode 100644 pkgs/development/libraries/opentracing-cpp/default.nix
 delete mode 100644 pkgs/development/python-modules/jaeger-client/default.nix
 delete mode 100644 pkgs/development/python-modules/opentracing/default.nix

diff --git a/pkgs/development/libraries/opentracing-cpp/default.nix b/pkgs/development/libraries/opentracing-cpp/default.nix
deleted file mode 100644
index a85aa6d14e46..000000000000
--- a/pkgs/development/libraries/opentracing-cpp/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
-stdenv.mkDerivation rec {
-  pname = "opentracing-cpp";
-  version = "1.6.0";
-  src = fetchFromGitHub {
-    owner = "opentracing";
-    repo = "opentracing-cpp";
-    rev = "v${version}";
-    sha256 = "09wdwbz8gbjgyqi764cyb6aw72wng6hwk44xpl432gl7whrrysvi";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "C++ implementation of the OpenTracing API";
-    homepage = "https://opentracing.io";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ rob ];
-  };
-
-}
diff --git a/pkgs/development/python-modules/jaeger-client/default.nix b/pkgs/development/python-modules/jaeger-client/default.nix
deleted file mode 100644
index c7130c8afc9d..000000000000
--- a/pkgs/development/python-modules/jaeger-client/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ buildPythonPackage
-, fetchPypi
-, lib
-, opentracing
-, threadloop
-, thrift
-, tornado
-}:
-
-buildPythonPackage rec {
-  pname = "jaeger-client";
-  version = "4.8.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "3157836edab8e2c209bd2d6ae61113db36f7ee399e66b1dcbb715d87ab49bfe0";
-  };
-
-  propagatedBuildInputs = [
-    threadloop
-    thrift
-    tornado
-    opentracing
-  ];
-
-  # FIXME: Missing dependencies: tchannel, opentracing_instrumentation
-  # opentracing_instrumentation: Requires "tornado" lower than 6. Current is 6.1.
-  # https://github.com/uber-common/opentracing-python-instrumentation/pull/115
-  doCheck = false;
-
-  pythonImportsCheck = [ "jaeger_client" ];
-
-  meta = with lib; {
-    description = "Jaeger bindings for Python OpenTracing API";
-    downloadPage = "https://pypi.org/project/jaeger-client/";
-    homepage = "https://github.com/jaegertracing/jaeger-client-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/opentracing/default.nix b/pkgs/development/python-modules/opentracing/default.nix
deleted file mode 100644
index 706c47714afe..000000000000
--- a/pkgs/development/python-modules/opentracing/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonAtLeast
-, isPy27
-, futures ? null
-, gevent
-, mock
-, pytestCheckHook
-, tornado
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "opentracing";
-  version = "2.4.0";
-  format = "setuptools";
-
-  # incompatible with asyncio changes in 3.11 and deprecated
-  # https://github.com/opentracing/specification/issues/163
-  disabled = pythonAtLeast "3.11";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a173117e6ef580d55874734d1fa7ecb6f3655160b8b8974a2a1e98e5ec9c840d";
-  };
-
-  propagatedBuildInputs = lib.optional isPy27 futures;
-
-  nativeCheckInputs = [
-    gevent
-    mock
-    pytestCheckHook
-    six
-    tornado
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/opentracing/opentracing-python";
-    description = "Platform API for OpenTracing";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ rakesh4g ];
-  };
-}
