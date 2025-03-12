From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annextimelog: 0.13.1 -> 0.14.0
Date: Wed, 12 Mar 2025 17:10:29 +0000
Message-ID: <389284.patch.d12b03a9b8a1@nixpkgs.nixlore.dev>
In-Reply-To: <389284@nixpkgs.nixlore.dev>
References: <389284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389284/commits/d12b03a9b8a17fffda73ad6d4ff2252265d099dc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/an/annextimelog/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/annextimelog/package.nix b/pkgs/by-name/an/annextimelog/package.nix
index 88a914f94f63..d1259995737b 100644
--- a/pkgs/by-name/an/annextimelog/package.nix
+++ b/pkgs/by-name/an/annextimelog/package.nix
@@ -2,32 +2,44 @@
   lib,
   python3,
   fetchFromGitLab,
+  fetchPypi,
 }:
 
+let
+  tzdata = python3.pkgs.tzdata.overrideAttrs rec {
+    version = "2023.4";
+
+    src = fetchPypi {
+      pname = "tzdata";
+      inherit version;
+      hash = "sha256-3VTJTylHZVIsdzmWSbT+/ZVSJHmmZKDOyH9BvrxhSMk=";
+    };
+  };
+in
 python3.pkgs.buildPythonApplication rec {
   pname = "annextimelog";
-  version = "0.13.1";
+  version = "0.14.0";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "nobodyinperson";
     repo = "annextimelog";
     rev = "v${version}";
-    hash = "sha256-VgeILw8WfqVrmsU/kBw+jHTOt2a6sVT7YgP2pKRp2AY=";
+    hash = "sha256-+3PkG33qKckagSVvVdqkypulO7uu5AMOv8fQiP8IUbs=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
     setuptools
     wheel
     poetry-core
-  ];
+  ] ++ [ tzdata ];
 
   propagatedBuildInputs = with python3.pkgs; [
     rich
   ];
 
   meta = with lib; {
-    description = "️Git Annex-backed Time Tracking";
+    description = "git-annex based cli time tracker";
     homepage = "https://gitlab.com/nobodyinperson/annextimelog";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ matthiasbeyer ];
