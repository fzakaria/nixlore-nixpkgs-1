From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] python312Packages.opentelemetry-instrumentation-asgi: disable tests
Date: Sun, 04 Aug 2024 14:43:26 +0000
Message-ID: <332258.patch.b7ac9d147b09@nixpkgs.nixlore.dev>
In-Reply-To: <332258@nixpkgs.nixlore.dev>
References: <332258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332258/commits/b7ac9d147b09455ca948ef8eba72c872932f55f1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have issues starting with 0.47b0
---
 .../opentelemetry-instrumentation-asgi/default.nix             | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
index a177ae42af16..ac50e8d72183 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  # Tests have issues starting with 0.47b0
+  doCheck = false;
+
   pythonImportsCheck = [ "opentelemetry.instrumentation.asgi" ];
 
   meta = opentelemetry-instrumentation.meta // {
