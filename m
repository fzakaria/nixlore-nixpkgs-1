From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.alive-progress: move LICENSE to $out/share/doc/ folder
Date: Tue, 13 May 2025 09:25:31 +0000
Message-ID: <406721.patch.c7147f069cf0@nixpkgs.nixlore.dev>
In-Reply-To: <406721@nixpkgs.nixlore.dev>
References: <406721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406721/commits/c7147f069cf05e6f510526bbf9d5398454c56fbe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 562860a24ea63a9bae632aab98ed03db0b3c029e)
---
 pkgs/development/python-modules/alive-progress/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/alive-progress/default.nix b/pkgs/development/python-modules/alive-progress/default.nix
index d024f5c40467..f981c8d1ae92 100644
--- a/pkgs/development/python-modules/alive-progress/default.nix
+++ b/pkgs/development/python-modules/alive-progress/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   grapheme,
   pytestCheckHook,
+  python,
   pythonOlder,
   setuptools,
 }:
@@ -24,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-yJhl0QrMHET9ISDc/D5AEQ7dTJkmcV2SWqy/xmG18uY=";
   };
 
+  postInstall = ''
+    mkdir -p $out/share/doc/python${python.pythonVersion}-$pname-$version/
+    mv $out/LICENSE $out/share/doc/python${python.pythonVersion}-$pname-$version/
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
