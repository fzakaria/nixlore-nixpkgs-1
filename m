From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mypy: Set `updateScript`
Date: Fri, 05 Jul 2024 17:24:35 +0000
Message-ID: <324867.patch.4c1349845842@nixpkgs.nixlore.dev>
In-Reply-To: <324867@nixpkgs.nixlore.dev>
References: <324867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324867/commits/4c134984584275b84536c4c55faefd2d710b01ef
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index ffdd8bc5ac2c..a0bfe126d5a4 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   pythonAtLeast,
   pythonOlder,
 
@@ -42,6 +43,9 @@ buildPythonPackage rec {
     rev = "refs/tags/v${version}";
     hash = "sha256-NCnc4C/YFKHN/kT7RTFCYs/yC00Kt1E7mWCoQuUjxG8=";
   };
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
 
   build-system = [
     mypy-extensions
