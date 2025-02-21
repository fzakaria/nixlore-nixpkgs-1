From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python313Packages.pyhiveapi: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:09 +0000
Message-ID: <383991.patch.f627acca9973@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/f627acca99737645b6cc575515faa9140d4f0fa5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhive-integration/default.nix            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
index 29319768f1c3..45c0d7196c92 100644
--- a/pkgs/development/python-modules/pyhive-integration/default.nix
+++ b/pkgs/development/python-modules/pyhive-integration/default.nix
@@ -27,10 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-lfBr889s6NHcos/kdzQa9HJEcQ4dfCEMjuLYiLzesfE=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "pre-commit" ""
-  '';
+  pythonRemoveDeps = [ "pre-commit" ];
 
   nativeBuildInputs = [
     setuptools
