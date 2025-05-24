From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! catnap: init at 2.1.1
Date: Sat, 24 May 2025 17:19:36 +0000
Message-ID: <410591.patch.c48029afa169@nixpkgs.nixlore.dev>
In-Reply-To: <410591@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591/commits/c48029afa1692070cebbdc5459c7461b16295aa6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catnap/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ca/catnap/package.nix b/pkgs/by-name/ca/catnap/package.nix
index c2b4e563f678..62f41c351cda 100644
--- a/pkgs/by-name/ca/catnap/package.nix
+++ b/pkgs/by-name/ca/catnap/package.nix
@@ -20,27 +20,16 @@
 # buildNimPackage doesn't work because there is no .nimble file
 stdenv.mkDerivation (finalAttrs: {
   pname = "catnap";
-  version = "0-unstable-2024-11-19";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "iinsertNameHere";
     repo = "catnap";
-    rev = "268e207ab39d217b6768229e371c9520688a3e68";
-    hash = "sha256-Q3Mjo3v9u6Y+CZA/08iTBBq5DmorfiDw1KEHQXvGaJE=";
-    leaveDotGit = true;
-    postFetch = ''
-      pushd $out
-      git rev-parse HEAD | tr -d '\n' > .commit-hash
-      rm -rf .git
-      popd
-    '';
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r/bZPrM+HpIcRPlUStDIBaU8ls9+S5g6XBSev4n00hw=";
   };
 
   postPatch = ''
-    substituteInPlace scripts/git-commit-id.sh \
-    --replace-fail '$(git rev-parse HEAD)' "$(cat .commit-hash)"
-    source ./scripts/git-commit-id.sh
-
     # As we need the $out reference, we can't use `replaceVars` here.
     cp ${./fallback-config.patch} fallback-config.patch
     substituteInPlace fallback-config.patch \
