From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] pypass: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:03 +0000
Message-ID: <383991.patch.9869d487b2e9@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/9869d487b2e935b3818fa0c8f148cf6fe3660ece
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypass/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index ee73ddc09ec4..ad8e17fc8bee 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -42,9 +42,9 @@ buildPythonPackage rec {
   ];
 
   # Remove enum34 requirement if Python >= 3.4
-  postPatch = lib.optionalString (pythonAtLeast "3.4") ''
-    substituteInPlace requirements.txt --replace "enum34" ""
-  '';
+  pythonRemoveDeps = lib.optionals (pythonAtLeast "3.4") [
+    "enum34"
+  ];
 
   build-system = [ setuptools ];
 
