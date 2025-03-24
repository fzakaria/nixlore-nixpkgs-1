From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.granian: enable checks, add pbsds as maintainer
Date: Mon, 24 Mar 2025 22:10:18 +0000
Message-ID: <392890.patch.df481d6d9499@nixpkgs.nixlore.dev>
In-Reply-To: <392890@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890/commits/df481d6d949987041cf4382aa599bf46dec2dd08
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/granian/default.nix        | 57 +++++++++++++++----
 1 file changed, 47 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 6435bd19b6e2..5a2953607dde 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -2,10 +2,18 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  cacert,
   buildPythonPackage,
   uvloop,
   click,
-  libiconv,
+  setproctitle,
+  watchfiles,
+  versionCheckHook,
+  pytestCheckHook,
+  pytest-asyncio,
+  websockets,
+  httpx,
+  sniffio,
   nix-update-script,
 }:
 
@@ -17,13 +25,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-YQ9+PcKXtSc+wdvhgDfSAfcv/y53oqcrPCEI9dDKFa0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    name = "${pname}-${version}";
+    inherit pname version src;
     hash = "sha256-XJ61+u5aGQis6YkfASD+WJHEKDBL+2ImqCAuQmm3A/g=";
   };
 
@@ -32,15 +39,42 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
-  buildInputs = [
-    libiconv
-  ];
-
   dependencies = [
-    uvloop
     click
   ];
 
+  optional-dependencies = {
+    pname = [ setproctitle ];
+    reload = [ watchfiles ];
+    # rloop = [ rloop ]; # not packaged
+    uvloop = [ uvloop ];
+  };
+
+  nativeCheckInputs = [
+    versionCheckHook
+    pytestCheckHook
+    pytest-asyncio
+    websockets
+    httpx
+    sniffio
+  ];
+
+  preCheck = ''
+    # collides with the one installed in $out
+    rm -rf granian/
+  '';
+
+  # needed for checks
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  __darwinAllowLocalNetworking = true;
+
+  pytestFlagsArray = [ "tests/" ];
+
+  pythonImportCheck = [ "granian" ];
+
+  versionCheckProgramArg = "--version";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -48,7 +82,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/emmett-framework/granian";
     license = lib.licenses.bsd3;
     mainProgram = "granian";
-    maintainers = with lib.maintainers; [ lucastso10 ];
+    maintainers = with lib.maintainers; [
+      lucastso10
+      pbsds
+    ];
     platforms = lib.platforms.unix;
   };
 }
