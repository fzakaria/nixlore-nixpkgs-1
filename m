From: "AtilaSaraiva" <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaytools: 0.1.1 -> 0.1.2
Date: Wed, 23 Oct 2024 05:50:09 +0000
Message-ID: <350643.patch.9b175cffd7ad@nixpkgs.nixlore.dev>
In-Reply-To: <350643@nixpkgs.nixlore.dev>
References: <350643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350643/commits/9b175cffd7ad8c6434f03f2c3cfc3222b38e4b43
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swaytools/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
index a5cde9f7f0cc..c6aa46864e9a 100644
--- a/pkgs/tools/wayland/swaytools/default.nix
+++ b/pkgs/tools/wayland/swaytools/default.nix
@@ -1,16 +1,20 @@
-{ lib, buildPythonApplication, fetchFromGitHub, slurp }:
+{ lib, setuptools, buildPythonApplication, fetchFromGitHub, slurp }:
 
 buildPythonApplication rec {
   pname = "swaytools";
-  version = "0.1.1";
+  version = "0.1.2";
+
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "tmccombs";
     repo = "swaytools";
     rev = version;
-    sha256 = "sha256-6Ec7MPqBia0PW+pBTAItLusWMg1wlFfEaxoh20/2uHg=";
+    sha256 = "sha256-UoWK53B1DNmKwNLFwJW1ZEm9dwMOvQeO03+RoMl6M0Q=";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   propagatedBuildInputs = [ slurp ];
 
   meta = with lib; {
