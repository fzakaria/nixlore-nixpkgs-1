From: "Tadas Barzdzius" <tadas@barzdzius.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poetry: 2.0.1 -> 2.1.1
Date: Wed, 05 Mar 2025 07:34:22 +0000
Message-ID: <387217.patch.166585287555@nixpkgs.nixlore.dev>
In-Reply-To: <387217@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217/commits/1665852875559ba9c355d290b16b487bb21ecc25
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/package.nix   |  4 ++--
 pkgs/by-name/po/poetry/unwrapped.nix | 16 +++++++++++-----
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 117b24bcc87d..42d10140e5ad 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -17,12 +17,12 @@ let
       # We keep the override around even when the versions match, as
       # it's likely to become relevant again after the next Poetry update.
       poetry-core = super.poetry-core.overridePythonAttrs (old: rec {
-        version = "2.0.1";
+        version = "2.1.1";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = "poetry-core";
           tag = version;
-          hash = "sha256-X3HFvnjbQ8An856QwSsWm5bmzs9KuscPE9LaVebNfgk=";
+          hash = "sha256-DeDfDaP+jPrN6F/lv6shVOG6+4VdD1nL9mz1wJn55Sc=";
         };
       });
     }
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index eaf89ada9a74..21a7e9032ccb 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   fetchFromGitHub,
   fetchpatch2,
+  findpython,
   installShellFiles,
   build,
   cachecontrol,
@@ -14,6 +15,7 @@
   installer,
   keyring,
   packaging,
+  pbs-installer,
   pkginfo,
   platformdirs,
   poetry-core,
@@ -36,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.0.1";
+  version = "2.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -45,14 +47,14 @@ buildPythonPackage rec {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-RpAoADxZmH9hQSEjufLBoKJsxIc74RnRxZB3RVNk/iE=";
+    hash = "sha256-2u0idmnXY0FNvc8peDMWIFAeGH/xdIfMrMErUdxc0UA=";
   };
 
   patches = [
     # https://github.com/python-poetry/poetry/pull/9939
     (fetchpatch2 {
-      url = "https://github.com/python-poetry/poetry/commit/89c0d02761229a8aa7ac5afcbc8935387bde4c5b.patch?full_index=1";
-      hash = "sha256-YuAevkmCSTGuFPfuKrJfcLUye1YGpnHSb9TFSW7F1SU=";
+      url = "https://github.com/python-poetry/poetry/commit/c2387ff3c878ab608d7616e4984fc01c4226416c.patch?full_index=1";
+      hash = "sha256-cxTDbFykRr+kGk4jYzKwhU8QEZvK5A/P8zxliXpE+Sg=";
     })
   ];
 
@@ -77,9 +79,11 @@ buildPythonPackage rec {
       cleo
       dulwich
       fastjsonschema
+      findpython
       installer
       keyring
       packaging
+      pbs-installer
       pkginfo
       platformdirs
       poetry-core
@@ -100,7 +104,9 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonOlder "3.10") [
       importlib-metadata
     ]
-    ++ cachecontrol.optional-dependencies.filecache;
+    ++ cachecontrol.optional-dependencies.filecache
+    ++ pbs-installer.optional-dependencies.download
+    ++ pbs-installer.optional-dependencies.install;
 
   postInstall = ''
     installShellCompletion --cmd poetry \
