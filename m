From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] weblate: relax qrcode constraint
Date: Mon, 21 Oct 2024 22:29:24 +0000
Message-ID: <350361.patch.07900c10c9a5@nixpkgs.nixlore.dev>
In-Reply-To: <350361@nixpkgs.nixlore.dev>
References: <350361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350361/commits/07900c10c9a5fbc132bf1a793ce852707e559ddc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 690eba3a3b28..88133c882c42 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -44,8 +44,12 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-cIwCNYXbg7l6z9OAkMAGJ783QI/nCOyrhLPURDcDv+Y=";
   };
 
-  # https://github.com/WeblateOrg/weblate/commit/1cf2a423b20fcd2dde18a43277311334e38208e7
-  pythonRelaxDeps = [ "rapidfuzz" ];
+  pythonRelaxDeps = [
+    # https://github.com/WeblateOrg/weblate/commit/9695f912b0d24ae999d9442bb49719b4bb552696
+    "qrcode"
+    # https://github.com/WeblateOrg/weblate/commit/1cf2a423b20fcd2dde18a43277311334e38208e7
+    "rapidfuzz"
+  ];
 
   patches = [
     # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
