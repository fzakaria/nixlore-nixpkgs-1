From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] domination: 1.3.1 -> 1.3.3
Date: Thu, 24 Apr 2025 22:35:58 +0000
Message-ID: <401577.patch.8afd746801f0@nixpkgs.nixlore.dev>
In-Reply-To: <401577@nixpkgs.nixlore.dev>
References: <401577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401577/commits/8afd746801f0cc6fcf69520617ecf490c3bc77dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aef69a3c05ca366cf20a0bd8d913483bbc2828cf)
---
 pkgs/by-name/do/domination/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/domination/package.nix b/pkgs/by-name/do/domination/package.nix
index d4c515088917..d4d43547ffbf 100644
--- a/pkgs/by-name/do/domination/package.nix
+++ b/pkgs/by-name/do/domination/package.nix
@@ -30,16 +30,18 @@ let
 in
 stdenv.mkDerivation {
   pname = "domination";
-  version = "1.3.1";
+  version = "1.3.3";
 
   # The .zip releases do not contain the build.xml file
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/domination/code/Domination";
     # There are no tags in the repository.
-    # Look for commits like "new version x.y.z info on website"
-    # or "website update for x.y.z".
-    rev = "2538";
-    hash = "sha256-wsLBHkQc1SW+PToyCXIek6qRrRga2nLLkM+5msrnsBo=";
+    # Look for "(svn rev X)" at
+    # https://sourceforge.net/p/domination/code/HEAD/tree/Domination/ChangeLog.txt
+    # Alternatively, look for revs like "changelog update",
+    # "new version x.y.z info on website", or "website update for x.y.z".
+    rev = "2616";
+    hash = "sha256-/h9TstRxMpeoEsIeSN0MRmyRsiBHomguIPch1Zda8s8=";
   };
 
   nativeBuildInputs = [
