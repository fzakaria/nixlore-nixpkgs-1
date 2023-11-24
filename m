From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khard: 0.18.0 -> 0.19.0
Date: Fri, 24 Nov 2023 10:50:26 +0000
Message-ID: <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
In-Reply-To: <269609@nixpkgs.nixlore.dev>
References: <269609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269609/commits/50cf210aeba6697e58cf02e57110efcd59902c93
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/lucc/khard/blob/v0.19.0/CHANGES#L4-L16 for the
changelog
---
 pkgs/applications/misc/khard/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index ff1bb3aa2e90..95bdb681beec 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -1,12 +1,14 @@
-{ lib, python3, fetchPypi, khard, testers }:
+{ lib, python3, fetchPypi, khard, testers, installShellFiles }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.18.0";
+  version = "0.19.0";
   pname = "khard";
+  format = "pyproject";
+  disabled = python3.pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "05860fdayqap128l7i6bcmi9kdyi2gx02g2pmh88d56xgysd927y";
+    hash = "sha256-5ki+adfz7m0+FbxC9+IXHLn8oeLKLkASuU15lyDATKQ=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -15,6 +17,7 @@ python3.pkgs.buildPythonApplication rec {
     sphinxHook
     sphinx-autoapi
     sphinx-autodoc-typehints
+    installShellFiles
   ];
 
   sphinxBuilders = [ "man" ];
@@ -28,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    install -D misc/zsh/_khard $out/share/zsh/site-functions/_khard
+    installShellCompletion --zsh misc/zsh/_khard
   '';
 
   preCheck = ''
