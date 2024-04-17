From: "Marco Burro" <marcoburro98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] trak: 0.0.4 -> 0.0.5
Date: Wed, 17 Apr 2024 22:00:36 +0000
Message-ID: <304910.patch.eeb87387aca9@nixpkgs.nixlore.dev>
In-Reply-To: <304910@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910/commits/eeb87387aca914cab46a96692fe47c2dc13122b9
X-GitHub-Login: buurro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trak/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
index 519736602378..e7539a6072fe 100644
--- a/pkgs/by-name/tr/trak/package.nix
+++ b/pkgs/by-name/tr/trak/package.nix
@@ -5,19 +5,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "trak";
-  version = "0.0.4";
+  version = "0.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lcfd";
     repo = "trak";
     rev = "v${version}";
-    hash = "sha256-Lc5/i/OuAwHoPo8SeBZe+JSstZov8K/ku7EMyb2I9Ng=";
+    hash = "sha256-YJMX7pNRWdNPyWNZ1HfpdYsKSStRWLcianLz6nScMa8=";
   };
 
   sourceRoot = "${src.name}/cli";
 
   propagatedBuildInputs = with python3Packages; [
+    questionary
     typer
   ] ++ typer.optional-dependencies.all;
 
