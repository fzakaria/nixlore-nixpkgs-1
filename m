From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proglog: 0.1.10 -> 0.1.12
Date: Sat, 03 May 2025 07:15:40 +0000
Message-ID: <403833.patch.ecda0e0adbff@nixpkgs.nixlore.dev>
In-Reply-To: <403833@nixpkgs.nixlore.dev>
References: <403833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403833/commits/ecda0e0adbff8e7cb06c75ec25e180c51fce2784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proglog/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/proglog/default.nix b/pkgs/development/python-modules/proglog/default.nix
index ebb674d14bda..1e7605b0907d 100644
--- a/pkgs/development/python-modules/proglog/default.nix
+++ b/pkgs/development/python-modules/proglog/default.nix
@@ -2,20 +2,23 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   tqdm,
 }:
 
 buildPythonPackage rec {
   pname = "proglog";
-  version = "0.1.10";
-  format = "setuptools";
+  version = "0.1.12";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ZYwoycguTK6y8l9Ij/+c6s4i+NabFdDByG1kJ15N2rQ=";
+    hash = "sha256-Nh7gdHIcJ3uJt1wGEzbLjF8ofJKwQ++lYsz3hmzakxw=";
   };
 
-  propagatedBuildInputs = [ tqdm ];
+  build-system = [ setuptools ];
+
+  dependencies = [ tqdm ];
 
   meta = with lib; {
     description = "Logs and progress bars manager for Python";
