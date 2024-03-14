From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.openusd: setuptools is only needed for build
Date: Thu, 14 Mar 2024 23:33:12 +0000
Message-ID: <296016.patch.35b335fe0773@nixpkgs.nixlore.dev>
In-Reply-To: <296016@nixpkgs.nixlore.dev>
References: <296016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296016/commits/35b335fe0773bdcfcc2781f3aa7de4481ae91e12
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openusd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index c8c6590f4098..b2bd04cb910f 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -84,6 +84,7 @@ buildPythonPackage rec {
     [
       cmake
       ninja
+      setuptools
     ]
     ++ lib.optionals withDocs [
       git
@@ -125,7 +126,6 @@ buildPythonPackage rec {
       jinja2
       numpy
       pyopengl
-      setuptools
     ]
     ++ lib.optionals (withTools || withUsdView) [
       pyside-tools-uic
