From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.bentoml: 1.2.18 -> 1.3.3
Date: Sat, 24 Aug 2024 02:48:01 +0000
Message-ID: <336924.patch.569142683bc2@nixpkgs.nixlore.dev>
In-Reply-To: <336924@nixpkgs.nixlore.dev>
References: <336924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336924/commits/569142683bc2eaf0d8a83fc6c82ceeb3d68ea8cf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bentoml/BentoML/compare/refs/tags/v1.2.18...v1.3.3

Changelog: https://github.com/bentoml/BentoML/releases/tag/v1.3.3
---
 .../python-modules/bentoml/default.nix        | 48 ++++++++++---------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/bentoml/default.nix b/pkgs/development/python-modules/bentoml/default.nix
index 828021217c41..f7d480485c69 100644
--- a/pkgs/development/python-modules/bentoml/default.nix
+++ b/pkgs/development/python-modules/bentoml/default.nix
@@ -7,6 +7,7 @@
   hatchling,
   hatch-vcs,
   aiohttp,
+  aiosqlite,
   attrs,
   cattrs,
   circus,
@@ -15,25 +16,38 @@
   cloudpickle,
   deepmerge,
   fs,
+  fs-s3fs,
+  grpcio,
+  grpcio-channelz,
+  grpcio-health-checking,
+  grpcio-reflection,
   httpx,
   httpx-ws,
   inflection,
+  inquirerpy,
   jinja2,
   numpy,
   nvidia-ml-py,
   opentelemetry-api,
+  opentelemetry-exporter-otlp,
+  opentelemetry-exporter-otlp-proto-http,
   opentelemetry-instrumentation,
   opentelemetry-instrumentation-aiohttp-client,
   opentelemetry-instrumentation-asgi,
+  opentelemetry-instrumentation-grpc,
   opentelemetry-sdk,
   opentelemetry-semantic-conventions,
   opentelemetry-util-http,
   packaging,
+  pandas,
   pathspec,
+  pillow,
   pip-requirements-parser,
-  pip-tools,
   prometheus-client,
+  protobuf,
   psutil,
+  pyarrow,
+  pydantic,
   python-dateutil,
   python-json-logger,
   python-multipart,
@@ -44,25 +58,10 @@
   starlette,
   tomli,
   tomli-w,
+  tritonclient,
+  uv,
   uvicorn,
   watchfiles,
-  fs-s3fs,
-  grpcio,
-  grpcio-health-checking,
-  opentelemetry-instrumentation-grpc,
-  protobuf,
-  grpcio-channelz,
-  grpcio-reflection,
-  pillow,
-  pydantic,
-  pandas,
-  pyarrow,
-  opentelemetry-exporter-otlp-proto-http,
-  # https://pypi.org/project/opentelemetry-exporter-jaeger-proto-grpc/
-  # , opentelemetry-exporter-jaeger # support for this exporter ends in july 2023
-  opentelemetry-exporter-otlp,
-  # , opentelemetry-exporter-zipkin
-  tritonclient,
   # native check inputs
   pytestCheckHook,
   pytest-xdist,
@@ -75,7 +74,7 @@
 }:
 
 let
-  version = "1.2.18";
+  version = "1.3.3";
   aws = [ fs-s3fs ];
   grpc = [
     grpcio
@@ -90,7 +89,10 @@ let
   ];
   grpc-reflection = grpc ++ [ grpcio-reflection ];
   grpc-channelz = grpc ++ [ grpcio-channelz ];
-  monitor-otlp = [ opentelemetry-exporter-otlp-proto-http ];
+  monitor-otlp = [
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation-grpc
+  ];
   # tracing-jaeger = [ opentelemetry-exporter-jaeger ];
   tracing-otlp = [ opentelemetry-exporter-otlp ];
   # tracing-zipkin = [ opentelemetry-exporter-zipkin ];
@@ -126,7 +128,7 @@ buildPythonPackage {
     owner = "bentoml";
     repo = "BentoML";
     rev = "refs/tags/v${version}";
-    hash = "sha256-giZteSikwS9YEcVMPCC9h2khbBgvUPRW1biAyixO13Y=";
+    hash = "sha256-PjmXPSPukLJ+iCpBdUynhcWCfFqplmdsgj0LYpodE/c=";
   };
 
   pythonRelaxDeps = [
@@ -148,6 +150,7 @@ buildPythonPackage {
 
   dependencies = [
     aiohttp
+    aiosqlite
     attrs
     cattrs
     circus
@@ -159,6 +162,7 @@ buildPythonPackage {
     httpx
     httpx-ws
     inflection
+    inquirerpy
     jinja2
     numpy
     nvidia-ml-py
@@ -172,7 +176,6 @@ buildPythonPackage {
     packaging
     pathspec
     pip-requirements-parser
-    pip-tools
     prometheus-client
     psutil
     pydantic
@@ -185,6 +188,7 @@ buildPythonPackage {
     simple-di
     starlette
     tomli-w
+    uv
     uvicorn
     watchfiles
   ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
