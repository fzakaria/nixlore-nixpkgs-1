From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.opentelemetry-instrumentation-grpc: mark as broken
Date: Sat, 27 Jul 2024 13:36:29 +0000
Message-ID: <330418.patch.d3c042f02c58@nixpkgs.nixlore.dev>
In-Reply-To: <330418@nixpkgs.nixlore.dev>
References: <330418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330418/commits/d3c042f02c58288035ffec7d6d712089e9468f9d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-grpc/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
index 1d400f8e53b0..6dc01accb96d 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
@@ -6,7 +6,6 @@
   hatchling,
   opentelemetry-api,
   opentelemetry-instrumentation,
-  opentelemetry-sdk,
   opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
   wrapt,
@@ -28,7 +27,6 @@ buildPythonPackage {
   dependencies = [
     opentelemetry-api
     opentelemetry-instrumentation
-    opentelemetry-sdk
     opentelemetry-semantic-conventions
     wrapt
   ];
@@ -55,5 +53,7 @@ buildPythonPackage {
   meta = opentelemetry-instrumentation.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-grpc";
     description = "OpenTelemetry Instrumentation for grpc";
+    # https://github.com/open-telemetry/opentelemetry-python-contrib/issues/2483
+    broken = lib.versionAtLeast grpcio.version "1.63";
   };
 }
