From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mandown: relax pillow dependency
Date: Thu, 05 Dec 2024 19:44:13 +0000
Message-ID: <362181.patch.d8c4e8552f8c@nixpkgs.nixlore.dev>
In-Reply-To: <362181@nixpkgs.nixlore.dev>
References: <362181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362181/commits/d8c4e8552f8c91d806cb55d9257c250af4439aba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit fdd511f607b8705934051df3d56425c5edf7740e)
---
 pkgs/development/python-modules/comicon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index da91b3947731..78ecc0715c81 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -28,7 +28,10 @@ buildPythonPackage rec {
     poetry-core
   ];
 
-  pythonRelaxDeps = [ "pypdf" ];
+  pythonRelaxDeps = [
+    "pillow"
+    "pypdf"
+  ];
 
   propagatedBuildInputs = [
     ebooklib
