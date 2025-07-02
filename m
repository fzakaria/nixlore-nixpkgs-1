From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bkyml: patch out setuptools runtime dependency
Date: Wed, 02 Jul 2025 22:42:54 +0000
Message-ID: <421927.patch.58f381e9f558@nixpkgs.nixlore.dev>
In-Reply-To: <421927@nixpkgs.nixlore.dev>
References: <421927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421927/commits/58f381e9f55871257030cf110c51f1bb0dfe1376
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bk/bkyml/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bk/bkyml/package.nix b/pkgs/by-name/bk/bkyml/package.nix
index ba1d5bdb2b44..c0843b934511 100644
--- a/pkgs/by-name/bk/bkyml/package.nix
+++ b/pkgs/by-name/bk/bkyml/package.nix
@@ -21,9 +21,9 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace setup.py \
       --replace-fail "['pyscaffold>=3.0a0,<3.1a0'] + " "" \
       --replace-fail "use_pyscaffold=True"  ""
-    substituteInPlace src/bkyml/skeleton.py --replace-fail \
-        "from bkyml import __version__" \
-        "__version__ = \"${version}\""
+    substituteInPlace src/bkyml/__init__.py \
+      --replace-fail "from pkg_resources" "# from pkg_resources" \
+      --replace-fail "get_distribution(dist_name).version" '"${version}"'
   '';
 
   build-system = with python3.pkgs; [
@@ -32,7 +32,6 @@ python3.pkgs.buildPythonApplication rec {
 
   dependencies = with python3.pkgs; [
     ruamel-yaml
-    setuptools
   ];
 
   # Don't run tests because they are broken when run within
