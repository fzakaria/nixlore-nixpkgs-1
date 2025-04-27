From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python313Packages.pygount: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:56 +0000
Message-ID: <402181.patch.f1da306515bb@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/f1da306515bbec78bf1fd364d4414c84284384cb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygount/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygount/default.nix b/pkgs/development/python-modules/pygount/default.nix
index c6c01e6988d5..f6d8cd3d55e2 100644
--- a/pkgs/development/python-modules/pygount/default.nix
+++ b/pkgs/development/python-modules/pygount/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-PFqcSnJoGL4bXFy3hu3Iurbb8QK1NqCDs8aJmMxP4Hc=";
   };
 
+  pythonRelaxDeps = [ "rich" ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
