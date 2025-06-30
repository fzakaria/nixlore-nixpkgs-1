From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] apko: move to finalAttrs pattern
Date: Mon, 30 Jun 2025 16:02:10 +0000
Message-ID: <421282.patch.3006e8537199@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282/commits/3006e8537199239cfd21916e450eb0824e95d4da
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apko/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index b5c663bbb15d..e75c0f61b665 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -5,14 +5,14 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "apko";
   version = "0.29.1";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
-    repo = pname;
-    tag = "v${version}";
+    repo = "apko";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PRT29c7WqjkWR4hqzzz8ek5IytsS3ntDlPQ/tzpARCk=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
@@ -32,7 +32,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X sigs.k8s.io/release-utils/version.gitVersion=v${version}"
+    "-X sigs.k8s.io/release-utils/version.gitVersion=v${finalAttrs.version}"
     "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
   ];
 
@@ -69,7 +69,7 @@ buildGoModule rec {
     runHook preInstallCheck
 
     $out/bin/apko --help
-    $out/bin/apko version 2>&1 | grep "v${version}"
+    $out/bin/apko version 2>&1 | grep "v${finalAttrs.version}"
 
     runHook postInstallCheck
   '';
@@ -86,4 +86,4 @@ buildGoModule rec {
       emilylange
     ];
   };
-}
+})
