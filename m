From: "Assistant" <assistant.moetron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flye: 2.9.4 -> 2.9.5
Date: Mon, 02 Sep 2024 11:16:21 +0000
Message-ID: <338986.patch.0e70b90d021a@nixpkgs.nixlore.dev>
In-Reply-To: <338986@nixpkgs.nixlore.dev>
References: <338986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338986/commits/0e70b90d021ac14146cc7bcc6dc7523cd5b8bfd8
X-GitHub-Login: Assistant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flye/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
index 41e098609597..95899f6a3e6e 100644
--- a/pkgs/by-name/fl/flye/package.nix
+++ b/pkgs/by-name/fl/flye/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "flye";
-  version = "2.9.4";
+  version = "2.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenderglass";
     repo = "flye";
     rev = "refs/tags/${version}";
-    hash = "sha256-lwiY0VTEsLMMXt1VowsS3jj44v30Z766xNRwQtQKr10=";
+    hash = "sha256-448PTdGueQVHFIDS5zMy+XKZCtEb0SqP8bspPLHMJn0=";
   };
 
   patches = [
@@ -34,12 +34,6 @@ python3Packages.buildPythonApplication rec {
       url = "https://github.com/mikolmogorov/Flye/commit/fb34f1ccfdf569d186a4ce822ee18eced736636b.patch";
       hash = "sha256-52bnZ8XyP0HsY2OpNYMU3xJgotNVdQc/O2w3XIReUdQ=";
     })
-    (fetchpatch {
-      # https://github.com/mikolmogorov/Flye/pull/670
-      name = "remove-find_module.patch";
-      url = "https://github.com/mikolmogorov/Flye/commit/441b1c6eb0f60b7c4fb1a40d659c7dabb7ad41b6.patch";
-      hash = "sha256-RytFIN1STK33/nvXpck6woQcwV/e1fmA8AgmptiIiDU=";
-    })
   ];
 
   postPatch = ''
