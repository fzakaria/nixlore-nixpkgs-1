From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipykernel: remove debugpy dependency
Date: Thu, 05 Sep 2024 14:11:47 +0000
Message-ID: <339807.patch.1ee00c97640c@nixpkgs.nixlore.dev>
In-Reply-To: <339807@nixpkgs.nixlore.dev>
References: <339807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339807/commits/1ee00c97640c87972d54ec826ce3ca7215cd0ed4
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipykernel/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ipykernel/default.nix b/pkgs/development/python-modules/ipykernel/default.nix
index 7fd770219301..dabad2fa8e13 100644
--- a/pkgs/development/python-modules/ipykernel/default.nix
+++ b/pkgs/development/python-modules/ipykernel/default.nix
@@ -8,7 +8,6 @@
   pythonOlder,
   appnope,
   comm,
-  debugpy,
   ipython,
   jupyter-client,
   jupyter-core,
@@ -37,15 +36,12 @@ buildPythonPackage rec {
   };
 
   # debugpy is optional, see https://github.com/ipython/ipykernel/pull/767
-  postPatch = ''
-    sed -i "/debugpy/d" pyproject.toml
-  '';
+  pythonRemoveDeps = [ "debugpy" ];
 
   nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs = [
     comm
-    debugpy
     ipython
     jupyter-client
     jupyter-core
