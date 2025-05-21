From: "Vincent Tourneur" <vincent@pimoid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.readline: 0.1 -> 0.2
Date: Wed, 21 May 2025 12:14:01 +0000
Message-ID: <409391.patch.7d22d9422454@nixpkgs.nixlore.dev>
In-Reply-To: <409391@nixpkgs.nixlore.dev>
References: <409391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409391/commits/7d22d942245462276faf2a184cf943355f02002a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as a maintainer.

(cherry picked from commit b67fbd8419cafce79613824e9561f17ee3b78921)
---
 maintainers/maintainer-list.nix                    |  6 ++++++
 .../development/ocaml-modules/readline/default.nix | 14 +++++++-------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 46eb508d451b..6763c52acb44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25091,6 +25091,12 @@
     github = "totoroot";
     githubId = 39650930;
   };
+  tournev = {
+    name = "Vincent Tourneur";
+    email = "vincent@pimoid.fr";
+    github = "vtourneur";
+    githubId = 48284424;
+  };
   ToxicFrog = {
     email = "toxicfrog@ancilla.ca";
     github = "ToxicFrog";
diff --git a/pkgs/development/ocaml-modules/readline/default.nix b/pkgs/development/ocaml-modules/readline/default.nix
index 4efafe2f4e32..b16aa5cff7f0 100644
--- a/pkgs/development/ocaml-modules/readline/default.nix
+++ b/pkgs/development/ocaml-modules/readline/default.nix
@@ -7,16 +7,16 @@
 
 buildDunePackage {
   pname = "readline";
-  version = "0.1";
+  version = "0.2";
 
   minimalOCamlVersion = "4.14";
 
   src = fetchFromGitLab {
     domain = "gitlab.inria.fr";
-    owner = "vtourneu";
-    repo = "readline-ocaml";
-    rev = "b3f84c8a006439142884d3e0df51b395d963f9fe";
-    hash = "sha256-h4kGbzwM88rPGj/KkHKgGyfyvkAYHP83ZY1INZzTaIE=";
+    owner = "acg";
+    repo = "dev/readline-ocaml";
+    tag = "v0.2";
+    hash = "sha256-qWxciodgINCFCxAVLdoU4z+ypWPYjrUwq8pU80saclw=";
   };
 
   patches = [ ./dune.patch ];
@@ -30,8 +30,8 @@ buildDunePackage {
 
   meta = {
     description = "OCaml bindings for GNU Readline";
-    homepage = "https://vtourneu.gitlabpages.inria.fr/readline-ocaml/readline/index.html";
+    homepage = "https://acg.gitlabpages.inria.fr/dev/readline-ocaml/readline/index.html";
     license = lib.licenses.cecill20;
-    maintainers = [ lib.maintainers.vbgl ];
+    maintainers = [ lib.maintainers.tournev ];
   };
 }
