From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python313Packages.anytree: fix build with poetry-core 2.0
Date: Mon, 27 Jan 2025 09:04:16 +0000
Message-ID: <377253.patch.bd0ada79464c@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/bd0ada79464c1683863314c6356439d716bd9b83
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anytree/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/anytree/default.nix b/pkgs/development/python-modules/anytree/default.nix
index 88a3ab54abdf..55f1b8d9ac13 100644
--- a/pkgs/development/python-modules/anytree/default.nix
+++ b/pkgs/development/python-modules/anytree/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    # drop [project.urls] section, poetry-core 2.0 compat issue
+    sed -i "/project\.urls/,+4d" pyproject.toml
+  '';
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [ six ];
