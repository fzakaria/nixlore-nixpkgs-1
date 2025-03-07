From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.normality: 2.5.0 -> 2.6.1
Date: Fri, 07 Mar 2025 20:14:37 +0000
Message-ID: <388015.patch.f0e2f34afec4@nixpkgs.nixlore.dev>
In-Reply-To: <388015@nixpkgs.nixlore.dev>
References: <388015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388015/commits/f0e2f34afec44a658199f73bb6be2fb09bcf20e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/normality/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/normality/default.nix b/pkgs/development/python-modules/normality/default.nix
index 9777c60b6723..3e46d2cdf2bf 100644
--- a/pkgs/development/python-modules/normality/default.nix
+++ b/pkgs/development/python-modules/normality/default.nix
@@ -2,8 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  setuptools,
-  setuptools-scm,
+  hatchling,
   text-unidecode,
   charset-normalizer,
   chardet,
@@ -13,20 +12,17 @@
 }:
 buildPythonPackage rec {
   pname = "normality";
-  version = "2.5.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pudo";
     repo = "normality";
     rev = version;
-    hash = "sha256-cGQpNhUqlT2B9wKDoDeDmyCNQLwWR7rTCLxnPHhMR0w=";
+    hash = "sha256-RsZP/GkEuPKGZK2+/57kvMwm9vk0FTKN2/XtOmfoZxA=";
   };
 
-  buildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  buildInputs = [ hatchling ];
 
   propagatedBuildInputs = [
     charset-normalizer
