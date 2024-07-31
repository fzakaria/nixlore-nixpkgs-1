From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: remove python311 fallback logic
Date: Wed, 31 Jul 2024 19:16:24 +0000
Message-ID: <331351.patch.f9ce054b9a15@nixpkgs.nixlore.dev>
In-Reply-To: <331351@nixpkgs.nixlore.dev>
References: <331351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331351/commits/f9ce054b9a157cf596b641b9ab0445a82e360fd5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nose seems to work now
---
 pkgs/by-name/fl/flexget/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 661c544776d2..0a620c2098c6 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -1,16 +1,9 @@
 { lib
 , python3
-, python311
 , fetchFromGitHub
 }:
 
-let
-  python = if (builtins.tryEval python3.pkgs.nose.outPath).success
-    then python3
-    else python311;
-in
-
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "flexget";
   version = "3.11.41";
   pyproject = true;
@@ -28,12 +21,12 @@ python.pkgs.buildPythonApplication rec {
     sed 's/[~<>=][^;]*//' -i requirements.txt
   '';
 
-  build-system = with python.pkgs; [
+  build-system = with python3.pkgs; [
     setuptools
     wheel
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3.pkgs; [
     # See https://github.com/Flexget/Flexget/blob/master/pyproject.toml
     apscheduler
     beautifulsoup4
