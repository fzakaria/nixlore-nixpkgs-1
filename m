From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: 0.2.5 -> 0.3.0
Date: Wed, 30 Oct 2024 18:05:46 +0000
Message-ID: <352433.patch.4b1a5b79860f@nixpkgs.nixlore.dev>
In-Reply-To: <352433@nixpkgs.nixlore.dev>
References: <352433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352433/commits/4b1a5b79860f677c7408c37be62ed93447dc17c0
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pytr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
index 6c1e92a9419a..7deda7e88f5e 100644
--- a/pkgs/by-name/py/pytr/package.nix
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -4,6 +4,7 @@
   lib,
   python3Packages,
   versionCheckHook,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -48,6 +49,10 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "pytr" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/pytr-org/pytr/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     description = "Use TradeRepublic in terminal and mass download all documents";
