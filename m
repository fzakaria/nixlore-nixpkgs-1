From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osc-cli: unpin defusedxml
Date: Tue, 08 Oct 2024 19:06:15 +0000
Message-ID: <347327.patch.fa186ab17542@nixpkgs.nixlore.dev>
In-Reply-To: <347327@nixpkgs.nixlore.dev>
References: <347327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347327/commits/fa186ab175425c130332d4fff19793fdb4c88162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osc-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osc-cli/package.nix b/pkgs/by-name/os/osc-cli/package.nix
index fc9db543b158..0af589f1e884 100644
--- a/pkgs/by-name/os/osc-cli/package.nix
+++ b/pkgs/by-name/os/osc-cli/package.nix
@@ -16,11 +16,15 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-7WXy+1NHwFvYmyi5xGfWpq/mbVGJ3WkgP5WQd5pvcC0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     python3.pkgs.setuptools
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  pythonRelaxDeps = [
+    "defusedxml"
+  ];
+
+  dependencies = with python3.pkgs; [
     defusedxml
     fire
     requests
