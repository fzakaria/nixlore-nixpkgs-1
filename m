From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dirsearch: fix build
Date: Mon, 07 Apr 2025 20:55:31 +0000
Message-ID: <396917.patch.6c0199204091@nixpkgs.nixlore.dev>
In-Reply-To: <396917@nixpkgs.nixlore.dev>
References: <396917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396917/commits/6c0199204091e50340ceac59733acb879533fbf4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dirsearch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
index 74b97e1f9ce3..f29892dec108 100644
--- a/pkgs/development/python-modules/dirsearch/default.nix
+++ b/pkgs/development/python-modules/dirsearch/default.nix
@@ -102,7 +102,7 @@ buildPythonPackage rec {
   ];
   pythonRemoveDeps = [
     # not available, see above
-    "ntlm-auth"
+    "ntlm_auth"
   ];
   pythonRelaxDeps = [
     # version checker doesn't recognize 0.8.0.rc2 as >=0.7.0
@@ -110,7 +110,7 @@ buildPythonPackage rec {
     # probably not but we don't have old charset-normalizer versions in nixpkgs
     # and requests also depends on it so we can't just override it with an
     # older version due to package duplication
-    "charset-normalizer"
+    "charset_normalizer"
   ];
 
   meta = {
