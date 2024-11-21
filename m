From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbit: 2.2.0 -> 2.3.1
Date: Thu, 21 Nov 2024 15:20:43 +0000
Message-ID: <357922.patch.932358f69549@nixpkgs.nixlore.dev>
In-Reply-To: <357922@nixpkgs.nixlore.dev>
References: <357922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357922/commits/932358f69549688699ad8402b24ee77d68a3fb74
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
 - https://github.com/natarajan-chidambaram/RABBIT/releases/tag/2.3.0
 - https://github.com/natarajan-chidambaram/RABBIT/releases/tag/2.3.1

Diff: https://github.com/natarajan-chidambaram/RABBIT/compare/2.2.0..2.3.1
---
 pkgs/by-name/ra/rabbit/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 2d94ea3e5128..9fb39a708577 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -5,28 +5,22 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "rabbit";
-  version = "2.2.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natarajan-chidambaram";
     repo = "RABBIT";
     rev = "refs/tags/${version}";
-    hash = "sha256-diy94QhgLHLvkb1kKhGDxiHAyQ43BNJUXjHFYahEDpw=";
+    hash = "sha256-QmP6yfVnlYoNVa4EUtKR9xbCnQW2V6deV0+hN9IGtic=";
   };
 
   pythonRelaxDeps = [
     "numpy"
-    "scikit-learn"
-    "scipy"
-    "tqdm"
-    "pandas"
-    "urllib3"
   ];
 
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
+  build-system = with python3.pkgs; [
+    setuptools
   ];
 
   dependencies = with python3.pkgs; [
