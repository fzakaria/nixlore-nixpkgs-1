From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.jishaku: 2.5.2 -> 2.5.1-unstable-2024-05-29
Date: Sun, 02 Jun 2024 20:39:59 +0000
Message-ID: <316734.patch.577dc101e6eb@nixpkgs.nixlore.dev>
In-Reply-To: <316734@nixpkgs.nixlore.dev>
References: <316734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316734/commits/577dc101e6eb4d36c970fb2610eb6d726f96263e
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jishaku/default.nix        | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index 6bff78eceea8..d8d6a94d353f 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -3,7 +3,6 @@
   bash,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   discordpy,
   click,
@@ -13,27 +12,21 @@
   pytestCheckHook,
   pytest-asyncio,
   youtube-dl,
+  unstableGitUpdater,
 }:
+
 buildPythonPackage rec {
   pname = "jishaku";
-  version = "2.5.2";
+  version = "2.5.1-unstable-2024-05-29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Gorialis";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-BWnuk6h80cKwRECyTuRvnYnTC78219oraeTNoqWDd1c=";
+    repo = "jishaku";
+    rev = "f68f4395cc58fca247b86967b52b35d95f2b7cd3";
+    hash = "sha256-1FBQNUC+qXBHWcY/7h2Rvw1anTD5BTYY/yAm+QnBlaQ=";
   };
 
-  patches = [
-    (fetchpatch {
-      # add entrypoint for install script
-      url = "https://github.com/Gorialis/jishaku/commit/b96cd55a1c2fd154c548f08019ccd6f7be9c7f90.patch";
-      hash = "sha256-laPoupwCC1Zthib8G+c1BXqTwZK0Z6up1DKVkhFicJ0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace jishaku/shell.py \
       --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
@@ -61,6 +54,8 @@ buildPythonPackage rec {
     "jishaku.features"
   ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "A debugging and testing cog for discord.py bots";
     homepage = "https://jishaku.readthedocs.io/en/latest";
