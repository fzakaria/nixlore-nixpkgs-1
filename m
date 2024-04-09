From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.clarifai: refac tor
Date: Tue, 09 Apr 2024 08:10:22 +0000
Message-ID: <302783.patch.7efb1fe2f3e5@nixpkgs.nixlore.dev>
In-Reply-To: <302783@nixpkgs.nixlore.dev>
References: <302783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302783/commits/7efb1fe2f3e58e92b4be8dea3191b06fe8389fa9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarifai/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index 661c7a74bf3a..c1771665e505 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -45,10 +45,13 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    pythonRelaxDepsHook
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   dependencies = [
     clarifai-grpc
     inquirerpy
