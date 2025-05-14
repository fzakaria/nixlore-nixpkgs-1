From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scriv: fix build by disabling test
Date: Wed, 14 May 2025 21:10:14 +0000
Message-ID: <407167.patch.de791e7b56a2@nixpkgs.nixlore.dev>
In-Reply-To: <407167@nixpkgs.nixlore.dev>
References: <407167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407167/commits/de791e7b56a21b9ede42e7c72398659d86d0e257
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scriv/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scriv/package.nix b/pkgs/by-name/sc/scriv/package.nix
index e3e3f84f3e3e..c6d475c2a4a0 100644
--- a/pkgs/by-name/sc/scriv/package.nix
+++ b/pkgs/by-name/sc/scriv/package.nix
@@ -49,9 +49,8 @@ python3.pkgs.buildPythonApplication rec {
   disabledTests = [
     # assumes we have checked out the full repo (including remotes)
     "test_real_get_github_repos"
-    # requires a newer pandoc version (as it tests for a specific format of the
-    # error message)
-    "test_bad_convert_to_markdown"
+    # test fails due to a pandoc bug (fixed in pandoc 3.6.4)
+    "test_convert_to_markdown"
   ];
 
   passthru.tests = {
