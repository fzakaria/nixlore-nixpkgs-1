From: "Marco Burro" <marcoburro98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] trak: suggested refactoring
Date: Wed, 17 Apr 2024 22:00:35 +0000
Message-ID: <304910.patch.ec9dc94cdaed@nixpkgs.nixlore.dev>
In-Reply-To: <304910@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910/commits/ec9dc94cdaed06942fd2b4109a4238d944782627
X-GitHub-Login: buurro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trak/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
index df74077ec8da..519736602378 100644
--- a/pkgs/by-name/tr/trak/package.nix
+++ b/pkgs/by-name/tr/trak/package.nix
@@ -8,16 +8,14 @@ python3Packages.buildPythonApplication rec {
   version = "0.0.4";
   pyproject = true;
 
-  src =
-    let
-      repo = fetchFromGitHub {
-        owner = "lcfd";
-        repo = "trak";
-        rev = "v${version}";
-        hash = "sha256-Lc5/i/OuAwHoPo8SeBZe+JSstZov8K/ku7EMyb2I9Ng=";
-      };
-    in
-    "${repo}/cli";
+  src = fetchFromGitHub {
+    owner = "lcfd";
+    repo = "trak";
+    rev = "v${version}";
+    hash = "sha256-Lc5/i/OuAwHoPo8SeBZe+JSstZov8K/ku7EMyb2I9Ng=";
+  };
+
+  sourceRoot = "${src.name}/cli";
 
   propagatedBuildInputs = with python3Packages; [
     typer
@@ -25,11 +23,11 @@ python3Packages.buildPythonApplication rec {
 
   build-system = [ python3Packages.poetry-core ];
 
-  meta = with lib; {
-    description = "Keep a record of the time you dedicate to your projects.";
+  meta = {
+    description = "Keep a record of the time you dedicate to your projects";
     homepage = "https://github.com/lcfd/trak";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ buurro ];
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ buurro ];
     mainProgram = "trak";
   };
 }
