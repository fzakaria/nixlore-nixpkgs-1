From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-sim: fix build
Date: Sun, 09 Feb 2025 03:26:45 +0000
Message-ID: <380526.patch.dc9228345284@nixpkgs.nixlore.dev>
In-Reply-To: <380526@nixpkgs.nixlore.dev>
References: <380526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380526/commits/dc922834528434d84680e43712199d3ac1e2467f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sim/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-sim/package.nix b/pkgs/by-name/gi/git-sim/package.nix
index 2cae12371b63..bf9bc52b782b 100644
--- a/pkgs/by-name/gi/git-sim/package.nix
+++ b/pkgs/by-name/gi/git-sim/package.nix
@@ -8,6 +8,7 @@
 let
   inherit (python3Packages)
     buildPythonApplication
+    setuptools
     gitpython
     manim
     opencv4
@@ -35,7 +36,7 @@ buildPythonApplication {
 
   patches = [ ./tests.patch ];
 
-  build-system = [ ];
+  build-system = [ setuptools ];
 
   pythonRemoveDeps = [ "opencv-python-headless" ];
 
