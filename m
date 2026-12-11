From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: Relax pycryptodomex dependency
Date: Fri, 11 Dec 2026 19:30:28 +0000
Message-ID: <600970.patch.7d6287b51491@nixpkgs.nixlore.dev>
In-Reply-To: <600970@nixpkgs.nixlore.dev>
References: <600970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600970/commits/7d6287b51491eaeebf0502def5374913ec2b4844
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d950427e26d71ee9c1c911c659df5d6b2b71f93)
---
 pkgs/by-name/my/mycli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index bbe91377222d..0db3dd9f04e1 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -4,7 +4,6 @@
   python3Packages,
   writableTmpDirAsHomeHook,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mycli";
   version = "2.20.0";
@@ -22,6 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "pycryptodomex"
     "pygments"
     "pymysql"
     "wcwidth"
