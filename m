From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.locust: 2.32.6 -> 2.33.1, fix build
Date: Tue, 11 Mar 2025 09:57:44 +0000
Message-ID: <388942.patch.339cd6b8a804@nixpkgs.nixlore.dev>
In-Reply-To: <388942@nixpkgs.nixlore.dev>
References: <388942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388942/commits/339cd6b8a8044a534686d924060151eec404c407
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/locust/default.nix         | 20 ++++++-------------
 .../python-modules/locust/webui.nix           |  2 +-
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/locust/default.nix b/pkgs/development/python-modules/locust/default.nix
index 29d5961a3c64..1d7056d38a80 100644
--- a/pkgs/development/python-modules/locust/default.nix
+++ b/pkgs/development/python-modules/locust/default.nix
@@ -4,8 +4,8 @@
   python,
   callPackage,
   fetchFromGitHub,
-  poetry-core,
-  poetry-dynamic-versioning,
+  hatchling,
+  hatch-vcs,
   pytestCheckHook,
   configargparse,
   cryptography,
@@ -26,20 +26,17 @@
 
 buildPythonPackage rec {
   pname = "locust";
-  version = "2.32.6";
+  version = "2.33.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "locustio";
     repo = "locust";
     tag = version;
-    hash = "sha256-KWPIZLdOx09iMlnczjmlzPmy32ozw0xEBZI9li+fJ24=";
+    hash = "sha256-cOYdf3F1OF1P4xFEG3isuiePIl1tHnjL7UVoFIpb40A=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'script = "pre_build.py"' ""
-
     substituteInPlace locust/test/test_main.py \
       --replace-fail '"locust"' '"${placeholder "out"}/bin/locust"'
 
@@ -52,14 +49,9 @@ buildPythonPackage rec {
     src = "${src}/locust/webui";
   };
 
-  preBuild = ''
-    mkdir -p $out/${python.sitePackages}/${pname}
-    ln -sf ${webui} $out/${python.sitePackages}/${pname}/webui
-  '';
-
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
 
   pythonRelaxDeps = [
diff --git a/pkgs/development/python-modules/locust/webui.nix b/pkgs/development/python-modules/locust/webui.nix
index c0a2a4f772c3..234dee29e2c1 100644
--- a/pkgs/development/python-modules/locust/webui.nix
+++ b/pkgs/development/python-modules/locust/webui.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-ek02mjB8DsBUOR28WSuqj6oVvxTq8EKTNXWFFI3OhuU=";
+    hash = "sha256-OTGTpAAxr8rmCi5oEWIWzwZqiP3Cx3vyc3r2kbcLyUg=";
   };
 
   nativeBuildInputs = [
