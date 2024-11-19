From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mandown: relax pillow dependency
Date: Tue, 19 Nov 2024 08:19:58 +0000
Message-ID: <357190.patch.fdd511f607b8@nixpkgs.nixlore.dev>
In-Reply-To: <357190@nixpkgs.nixlore.dev>
References: <357190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357190/commits/fdd511f607b8705934051df3d56425c5edf7740e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
