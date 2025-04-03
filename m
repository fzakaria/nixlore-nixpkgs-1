From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312modules.humanize: v4.12.1 -> v4.12.2
Date: Thu, 03 Apr 2025 12:54:16 +0000
Message-ID: <395755.patch.559dfd1013f0@nixpkgs.nixlore.dev>
In-Reply-To: <395755@nixpkgs.nixlore.dev>
References: <395755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395755/commits/559dfd1013f067cb1d829c7eaa0298cbb75c8e28
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/python-humanize/humanize/releases/tag/4.12.2
---
 pkgs/development/python-modules/humanize/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index 7017be60e707..d9e166c9b2f9 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "humanize";
-  version = "4.12.1";
+  version = "4.12.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "python-humanize";
     repo = "humanize";
     tag = version;
-    hash = "sha256-sj7c44KQ5jGkmans2EyAn9qMS4+GGu3hcSt7PRiTGKk=";
+    hash = "sha256-MGWjh7C9JXTwH+eLyrjU0pjcZ2+oH925eiqHgBS8198=";
   };
 
   nativeBuildInputs = [
@@ -31,12 +31,6 @@ buildPythonPackage rec {
     gettext
   ];
 
-  postPatch = ''
-    # Remove dependency on pytest-cov
-    substituteInPlace pyproject.toml --replace-fail \
-      '"ignore:sys.monitoring isn'"'"'t available, using default core:coverage.exceptions.CoverageWarning",' ""
-  '';
-
   postBuild = ''
     scripts/generate-translation-binaries.sh
   '';
