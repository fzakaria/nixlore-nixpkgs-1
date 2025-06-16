From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] patray: use python312
Date: Mon, 16 Jun 2025 20:23:30 +0000
Message-ID: <417345.patch.368f285bdb35@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345/commits/368f285bdb35dac6f8bb235c1358e17b1f315179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shiboken2, and thus pyside2, is broken on Python 3.13.
---
 pkgs/by-name/pa/patray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patray/package.nix b/pkgs/by-name/pa/patray/package.nix
index b17928eec9ca..06a6a40fac0f 100644
--- a/pkgs/by-name/pa/patray/package.nix
+++ b/pkgs/by-name/pa/patray/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python3,
+  python312,
   fetchPypi,
   qt5,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python312.pkgs.buildPythonApplication rec {
   pname = "patray";
   version = "0.1.2";
 
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
     sed -i '/pyside2/d' requirements/production.in
   '';
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python312.pkgs; [
     pulsectl
     loguru
     cock
