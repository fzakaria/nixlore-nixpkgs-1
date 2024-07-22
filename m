From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.type-infer: unbreak by relaxing dep constraint
Date: Mon, 22 Jul 2024 01:40:54 +0000
Message-ID: <329042.patch.b885e435e310@nixpkgs.nixlore.dev>
In-Reply-To: <329042@nixpkgs.nixlore.dev>
References: <329042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329042/commits/b885e435e310d9fe4952210231849b2e6f9e0298
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/264612427
---
 pkgs/development/python-modules/type-infer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index 93fcfe9b18d7..2d9022520150 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     hash = "sha256-F+gfA7ofrbMEE5SrVt9H3s2mZKQLyr6roNUmL4EMJbI=";
   };
 
+  pythonRelaxDeps = [ "psutil" ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
