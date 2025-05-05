From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq: Fix bug when supplying release src.
Date: Mon, 05 May 2025 15:01:37 +0000
Message-ID: <404391.patch.d5fa7855bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <404391@nixpkgs.nixlore.dev>
References: <404391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404391/commits/d5fa7855bfbd1e274137757952f90922de27f915
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of Nix precedence rules, the previous version of `mkCoqDerivation`
required that the supplied `src` parameter to a package's release were a
function that returned the source.  If an actual source was provided, a
confusing error message was thrown.  This commit fixes this issue.
---
 pkgs/build-support/coq/meta-fetch/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
index cc435b299cfd..84819993c48a 100644
--- a/pkgs/build-support/coq/meta-fetch/default.nix
+++ b/pkgs/build-support/coq/meta-fetch/default.nix
@@ -148,14 +148,15 @@ switch arg [
       in
       {
         version = rv.version or v;
-        src = rv.src or fetcher (
-          location
-          // {
-            rev = releaseRev v;
-            artifact = releaseArtifact v;
-          }
-          // rv
-        );
+        src =
+          rv.src or (fetcher (
+            location
+            // {
+              rev = releaseRev v;
+              artifact = releaseArtifact v;
+            }
+            // rv
+          ));
       };
   }
   {
