From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.setuptools-git-versioning: refactor, switch to tomli
Date: Fri, 17 Jan 2025 08:29:30 +0000
Message-ID: <374483.patch.4dd98bc7f1fc@nixpkgs.nixlore.dev>
In-Reply-To: <374483@nixpkgs.nixlore.dev>
References: <374483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374483/commits/4dd98bc7f1fcaee08c467790fc7ea433dc893f60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toml is still needed in tests
---
 .../python-modules/setuptools-git-versioning/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index 1343ef340681..fb69ff6313f8 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -11,7 +11,7 @@
   pythonOlder,
   setuptools,
   toml,
-  wheel,
+  tomli,
 }:
 
 buildPythonPackage rec {
@@ -26,15 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-Slf6tq83LajdTnr98SuCiFIdm/6auzftnARLAOBgyng=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     packaging
     setuptools
-  ] ++ lib.optionals (pythonOlder "3.11") [ toml ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   pythonImportsCheck = [ "setuptools_git_versioning" ];
 
