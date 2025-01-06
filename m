From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dctorch: allow Numpy 2
Date: Mon, 06 Jan 2025 15:36:03 +0000
Message-ID: <371474.patch.4fee6c08f7a0@nixpkgs.nixlore.dev>
In-Reply-To: <371474@nixpkgs.nixlore.dev>
References: <371474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371474/commits/4fee6c08f7a0cceac89242a5e95e8484617c2d68
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dctorch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dctorch/default.nix b/pkgs/development/python-modules/dctorch/default.nix
index 90bfbceae4c2..d05eaac00540 100644
--- a/pkgs/development/python-modules/dctorch/default.nix
+++ b/pkgs/development/python-modules/dctorch/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dctorch" ];
 
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
   doCheck = false; # no tests
 
   meta = with lib; {
