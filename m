From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] turses: refactor
Date: Thu, 16 Jan 2025 08:11:01 +0000
Message-ID: <374245.patch.e4e3673a1ce7@nixpkgs.nixlore.dev>
In-Reply-To: <374245@nixpkgs.nixlore.dev>
References: <374245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374245/commits/e4e3673a1ce78216adcd9f88c405d2cd09091f00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turses/package.nix | 40 +++++++++++++++++-------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/tu/turses/package.nix b/pkgs/by-name/tu/turses/package.nix
index 43008d436c92..bd8a3bb27806 100644
--- a/pkgs/by-name/tu/turses/package.nix
+++ b/pkgs/by-name/tu/turses/package.nix
@@ -19,10 +19,10 @@ let
         src = fetchFromGitHub {
           owner = "tweepy";
           repo = "tweepy";
-          rev = "v${version}";
-          sha256 = "0k4bdlwjna6f1k19jki4xqgckrinkkw8b9wihzymr1l04rwd05nw";
+          tag = "v${version}";
+          hash = "sha256-3BbQeCaAhlz9h5GnhficNubJHu4kTpnCDM4oKzlti0w=";
         };
-        propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [
+        dependencies = oldAttrs.dependencies ++ [
           super.six
           super.requests.optional-dependencies.socks
         ];
@@ -36,13 +36,29 @@ with py.pkgs;
 buildPythonPackage rec {
   pname = "turses";
   version = "0.3.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "15mkhm3b5ka42h8qph0mhh8izfc1200v7651c62k7ldcs50ib9j6";
+    hash = "sha256-RqYVQdGs0TOFYaGYswEQgbkfEYQVwIsRFETNskaFs5Y=";
   };
 
-  propagatedBuildInputs = with py.pkgs; [
+  pythonRelaxDeps = [
+    "urwid"
+    "future"
+    "tweepy"
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_config.py \
+      --replace-fail "config.generate_config_file.assert_called_once()" "assert config.generate_config_file.call_count == 1"
+    substituteInPlace tests/test_meta.py \
+      --replace-fail "self.observer.update.assert_called_once()" "assert self.observer.update.call_count == 1"
+  '';
+
+  build-system = with py.pkgs; [ setuptools ];
+
+  dependencies = with py.pkgs; [
     urwid
     tweepy
     future
@@ -69,17 +85,6 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "urwid==1.3.0" "urwid" \
-      --replace "future==0.14.3" "future" \
-      --replace "tweepy==3.3.0" "tweepy"
-    substituteInPlace tests/test_config.py \
-      --replace "config.generate_config_file.assert_called_once()" "assert config.generate_config_file.call_count == 1"
-    substituteInPlace tests/test_meta.py \
-      --replace "self.observer.update.assert_called_once()" "assert self.observer.update.call_count == 1"
-  '';
-
   checkPhase = ''
     TMP_TURSES=`echo turses-$RANDOM`
     mkdir $TMP_TURSES
@@ -89,10 +94,11 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Twitter client for the console";
-    mainProgram = "turses";
     homepage = "https://github.com/louipc/turses";
+    changelog = "https://github.com/louipc/turses/blob/v${version}/HISTORY.rst";
     license = licenses.gpl3Only;
     maintainers = [ ];
+    mainProgram = "turses";
     platforms = platforms.unix;
   };
 }
