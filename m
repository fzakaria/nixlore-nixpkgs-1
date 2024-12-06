From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umr: 1.0.8 -> 1.0.10
Date: Fri, 06 Dec 2024 19:08:40 +0000
Message-ID: <362535.patch.bcada687edd3@nixpkgs.nixlore.dev>
In-Reply-To: <362535@nixpkgs.nixlore.dev>
References: <362535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362535/commits/bcada687edd399732ad79f3e313e99a1d2529322
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 1.0.10 (latest tag: https://gitlab.freedesktop.org/tomstdenis/umr/-/tags)
Static libs are not installed anymore, so remove `postInstall`.
---
 pkgs/by-name/um/umr/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/um/umr/package.nix b/pkgs/by-name/um/umr/package.nix
index aa9b63c3d0d7..8325fe4f3654 100644
--- a/pkgs/by-name/um/umr/package.nix
+++ b/pkgs/by-name/um/umr/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation rec {
   pname = "umr";
-  version = "1.0.8";
+  version = "1.0.10";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "tomstdenis";
     repo = "umr";
     rev = version;
-    hash = "sha256-ODkTYHDrKWNvjiEeIyfsCByf7hyr5Ps9ytbKb3253bU=";
+    hash = "sha256-i0pTcg1Y+G/nGZSbMtlg37z12gF4heitEl5L4gfVO9c=";
   };
 
   nativeBuildInputs = [
@@ -47,11 +47,6 @@ stdenv.mkDerivation rec {
     bash-completion # Tries to create bash-completions in /var/empty otherwise?
   ];
 
-  # Remove static libraries (there are no dynamic libraries in there)
-  postInstall = ''
-    rm -r $out/lib
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
