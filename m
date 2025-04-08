From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] staging: change 'rev' to 'tag' in a few places
Date: Tue, 08 Apr 2025 08:07:43 +0000
Message-ID: <397032.patch.efb8ed512ebb@nixpkgs.nixlore.dev>
In-Reply-To: <397032@nixpkgs.nixlore.dev>
References: <397032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397032/commits/efb8ed512ebbd6419615402fa7533dddacb13996
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so `nix-instantiate --eval --strict --json --show-trace
pkgs/top-level/release-attrpaths-superset.nix -A paths -I . --option
restrict-eval true --option allow-import-from-derivation false --arg
enableWarnings false` succeeds again
---
 pkgs/development/python-modules/calver/default.nix   | 2 +-
 pkgs/development/python-modules/hpack/default.nix    | 2 +-
 pkgs/development/python-modules/pyflakes/default.nix | 2 +-
 pkgs/development/python-modules/tomli-w/default.nix  | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
index 1a9a5491163c..b7d86becbf10 100644
--- a/pkgs/development/python-modules/calver/default.nix
+++ b/pkgs/development/python-modules/calver/default.nix
@@ -16,7 +16,7 @@ let
     src = fetchFromGitHub {
       owner = "di";
       repo = "calver";
-      rev = version;
+      tag = version;
       hash = "sha256-F7OnhwlwCw6cZeigmzyyIkttQMfxFoC2ynpxw0FGYMo=";
     };
 
diff --git a/pkgs/development/python-modules/hpack/default.nix b/pkgs/development/python-modules/hpack/default.nix
index fcf5b96757f6..e4af4b807463 100644
--- a/pkgs/development/python-modules/hpack/default.nix
+++ b/pkgs/development/python-modules/hpack/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-hyper";
     repo = "hpack";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-vbxfDlRDwMXuzkPO0oceCpSz1ekLNxLSj4iocdHo680=";
   };
 
diff --git a/pkgs/development/python-modules/pyflakes/default.nix b/pkgs/development/python-modules/pyflakes/default.nix
index fe1e08190fc6..88b8887519f9 100644
--- a/pkgs/development/python-modules/pyflakes/default.nix
+++ b/pkgs/development/python-modules/pyflakes/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pyflakes";
-    rev = version;
+    tag = version;
     hash = "sha256-nNug9EZ0coI095/QJu/eK1Ozlt01INT+mLlYdqrJuzE=";
   };
 
diff --git a/pkgs/development/python-modules/tomli-w/default.nix b/pkgs/development/python-modules/tomli-w/default.nix
index 6618d25848ab..618d0bb8c174 100644
--- a/pkgs/development/python-modules/tomli-w/default.nix
+++ b/pkgs/development/python-modules/tomli-w/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hukkin";
     repo = "tomli-w";
-    rev = version;
+    tag = version;
     hash = "sha256-Du37ySvAL9iwGec5wbWxwLTYm+kcDSOs5OJ5Sw7R87g=";
   };
 
