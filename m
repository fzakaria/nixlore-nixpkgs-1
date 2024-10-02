From: "Jonas" <30345682+Jonas-Finkler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use --replace-fail
Date: Wed, 02 Oct 2024 09:43:41 +0000
Message-ID: <345897.patch.611a81b5f916@nixpkgs.nixlore.dev>
In-Reply-To: <345897@nixpkgs.nixlore.dev>
References: <345897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345897/commits/611a81b5f916340d70f949b976876750524b3ad9
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/development/python-modules/pymatgen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 3d20e18e8faf..2b133f061bf3 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   prePatch = ''
     # Upstream switched to building against numpy2 but should still be compatible with numpy1
-    substituteInPlace pyproject.toml --replace "numpy>=2.1.0" "numpy>=1.26.0"
+    substituteInPlace pyproject.toml --replace-fail "numpy>=2.1.0" "numpy>=1.26.0"
   '';
 
   build-system = [ setuptools ];
