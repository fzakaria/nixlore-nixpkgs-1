From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-big-picture: 1.1.1 -> 1.3.0
Date: Sat, 22 Feb 2025 01:20:53 +0000
Message-ID: <384097.patch.b0bd45232771@nixpkgs.nixlore.dev>
In-Reply-To: <384097@nixpkgs.nixlore.dev>
References: <384097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384097/commits/b0bd452327716c87c4baed46e4a1b2c6021d2a5a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-big-picture/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/git-big-picture/package.nix b/pkgs/by-name/gi/git-big-picture/package.nix
index 43d127a2aae7..818fbd13b5b2 100644
--- a/pkgs/by-name/gi/git-big-picture/package.nix
+++ b/pkgs/by-name/gi/git-big-picture/package.nix
@@ -1,26 +1,28 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
   git,
   graphviz,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "git-big-picture";
-  version = "1.1.1";
-  format = "wheel";
+  version = "1.3.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit format version;
-    pname = "git_big_picture"; # underscores needed for working download URL
-    python = "py3"; # i.e. no Python 2.7
-    sha256 = "a20a480057ced1585c4c38497d27a5012f12dd29697313f0bb8fa6ddbb5c17d8";
+  src = fetchFromGitHub {
+    owner = "git-big-picture";
+    repo = "git-big-picture";
+    tag = "v${version}";
+    hash = "sha256-aBwSw7smeRkkXSPY02Cs+jFI1wvgj1JisUny+R8G59E=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   postFixup = ''
     wrapProgram $out/bin/git-big-picture \
-      --prefix PATH ":" ${
+      --prefix PATH : ${
         lib.makeBinPath [
           git
           graphviz
