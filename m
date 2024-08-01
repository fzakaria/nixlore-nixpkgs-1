From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.asgiref: restore version 3.7.2
Date: Thu, 01 Aug 2024 19:40:59 +0000
Message-ID: <331590.patch.57a764ebe845@nixpkgs.nixlore.dev>
In-Reply-To: <331590@nixpkgs.nixlore.dev>
References: <331590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331590/commits/57a764ebe8450c64bd93468c9c10f9e7d211fd91
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asgiref/3_7.nix | 16 ++++++++++++++++
 pkgs/top-level/python-packages.nix              | 10 ++++++++--
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/asgiref/3_7.nix

diff --git a/pkgs/development/python-modules/asgiref/3_7.nix b/pkgs/development/python-modules/asgiref/3_7.nix
new file mode 100644
index 000000000000..ea5e67330cd0
--- /dev/null
+++ b/pkgs/development/python-modules/asgiref/3_7.nix
@@ -0,0 +1,16 @@
+{ fetchFromGitHub, asgiref }:
+
+let
+  version = "3.7.2";
+in
+asgiref.overrideAttrs (oldAttrs: {
+  name = builtins.replaceStrings [ oldAttrs.version ] [ version ] oldAttrs.name;
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "django";
+    repo = "asgiref";
+    rev = "refs/tags/${version}";
+    hash = "sha256-VW1PBh6+nLMD7qxmL83ymuxCPYKVY3qGKsB7ZiMqMu8=";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7cce422d313..a9925ff79fd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -823,6 +823,8 @@ self: super: with self; {
 
   asgiref = callPackage ../development/python-modules/asgiref { };
 
+  asgiref3_7 = callPackage ../development/python-modules/asgiref/3_7.nix { };
+
   asks = callPackage ../development/python-modules/asks { };
 
   asmog = callPackage ../development/python-modules/asmog { };
@@ -9484,7 +9486,9 @@ self: super: with self; {
 
   opentelemetry-instrumentation-aiohttp-client = callPackage ../development/python-modules/opentelemetry-instrumentation-aiohttp-client { };
 
-  opentelemetry-instrumentation-asgi = callPackage ../development/python-modules/opentelemetry-instrumentation-asgi { };
+  opentelemetry-instrumentation-asgi = callPackage ../development/python-modules/opentelemetry-instrumentation-asgi {
+    asgiref = pkgs.python3Packages.asgiref3_7;
+  };
 
   opentelemetry-instrumentation-django = callPackage ../development/python-modules/opentelemetry-instrumentation-django { };
 
@@ -9502,7 +9506,9 @@ self: super: with self; {
 
   opentelemetry-sdk = callPackage ../development/python-modules/opentelemetry-sdk { };
 
-  opentelemetry-test-utils = callPackage ../development/python-modules/opentelemetry-test-utils { };
+  opentelemetry-test-utils = callPackage ../development/python-modules/opentelemetry-test-utils {
+    asgiref = pkgs.python3Packages.asgiref3_7;
+  };
 
   opentelemetry-util-http = callPackage ../development/python-modules/opentelemetry-util-http { };
 
