From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardimpose: 0.2.1 -> 0.2.1-unstable-2024-12-28
Date: Wed, 15 Jan 2025 08:19:46 +0000
Message-ID: <373973.patch.c917a46b0194@nixpkgs.nixlore.dev>
In-Reply-To: <373973@nixpkgs.nixlore.dev>
References: <373973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373973/commits/c917a46b01944035ffa8c2ce05106ef0f84e4c87
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05a2eef947121aec7eca9def9676402edadc7e23)
---
 .../python-modules/cardimpose/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
index fc4382b2af3b..5983f55a5aee 100644
--- a/pkgs/development/python-modules/cardimpose/default.nix
+++ b/pkgs/development/python-modules/cardimpose/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   pymupdf,
 }:
 buildPythonPackage rec {
   pname = "cardimpose";
-  version = "0.2.1";
+  version = "0.2.1-unstable-2024-12-28";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7GyLTUzWd9cZ8/k+0FfzKW3H2rKZ3NHqkZkNmiQ+Tec=";
+  src = fetchFromGitHub {
+    owner = "frsche";
+    repo = "cardimpose";
+    rev = "eb26a9795e20db3e3dd5b62dbcbbad547cb05a55";
+    hash = "sha256-Fel0YOe2D76h+QAon/wxI6EsZhfLca+0ncNi9i888+E=";
   };
 
   build-system = [ setuptools ];
