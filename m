From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pssh: 2.3.4 -> 2.3.5
Date: Fri, 04 Jul 2025 21:30:26 +0000
Message-ID: <422531.patch.153d766e1dd9@nixpkgs.nixlore.dev>
In-Reply-To: <422531@nixpkgs.nixlore.dev>
References: <422531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422531/commits/153d766e1dd9ad9543082cfa2cf6408f88b486b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lilydjwg/pssh/blob/v2.3.5/ChangeLog
---
 pkgs/by-name/ps/pssh/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/pssh/package.nix b/pkgs/by-name/ps/pssh/package.nix
index 465256ee69ba..926f122b9e44 100644
--- a/pkgs/by-name/ps/pssh/package.nix
+++ b/pkgs/by-name/ps/pssh/package.nix
@@ -8,16 +8,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pssh";
-  version = "2.3.4";
-  format = "setuptools";
+  version = "2.3.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "pssh";
-    rev = "v${version}";
-    hash = "sha256-B1dIa6hNeq4iE8GKVhTp3Gzq7vp+v5Yyzj8uF8X71yg=";
+    tag = "v${version}";
+    hash = "sha256-JZOO5xmW34lvWzGL4tC9fquZOOYhub0/aa/iQ63rjHE=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   postPatch = ''
     for f in bin/*; do
       substituteInPlace $f \
@@ -37,6 +39,7 @@ python3Packages.buildPythonApplication rec {
       including pssh, pscp, prsync, pnuke and pslurp.
     '';
     inherit (src.meta) homepage;
+    changelog = "https://github.com/lilydjwg/pssh/blob/${src.tag}/ChangeLog";
     license = licenses.bsd3;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ chris-martin ];
