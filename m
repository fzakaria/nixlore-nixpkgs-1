From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/62] python312Packages.opentelemetry-instrumentation-grpc: fix build
Date: Tue, 26 Dec 2023 13:38:03 +0000
Message-ID: <276919.patch.897646422cd1@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919/commits/897646422cd198a833c0f7dbe7baf335ebc1f014
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-grpc/default.nix  | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
index 6dc01accb96d..9cf347c046ac 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  fetchpatch2,
   pythonOlder,
   hatchling,
   opentelemetry-api,
@@ -20,6 +21,16 @@ buildPythonPackage {
 
   disabled = pythonOlder "3.8";
 
+  patches = [
+    (fetchpatch2 {
+      name = "grpcio-compatibility.patch";
+      url = "https://github.com/open-telemetry/opentelemetry-python-contrib/commit/1c8d8ef5368c15d27c0973ce80787fd94c7b3176.patch";
+      includes = [ "src/opentelemetry/instrumentation/grpc/grpcext/_interceptor.py" ];
+      stripLen = 2;
+      hash = "sha256-FH/VubT93kwh7nWQyPfECTIayMqWIjQYSEY5TER+4vY=";
+    })
+  ];
+
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-grpc";
 
   build-system = [ hatchling ];
@@ -53,7 +64,5 @@ buildPythonPackage {
   meta = opentelemetry-instrumentation.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-grpc";
     description = "OpenTelemetry Instrumentation for grpc";
-    # https://github.com/open-telemetry/opentelemetry-python-contrib/issues/2483
-    broken = lib.versionAtLeast grpcio.version "1.63";
   };
 }
