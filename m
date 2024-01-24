From: "Ray Foss" <ray@vblip.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs(google-cloud-sdk-gce): Clarify which package you should use in description.
Date: Wed, 24 Jan 2024 16:23:06 +0000
Message-ID: <283536.patch.4c7269096f8d@nixpkgs.nixlore.dev>
In-Reply-To: <283536@nixpkgs.nixlore.dev>
References: <283536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283536/commits/4c7269096f8dffc75e8e66834db56ae41c6d77f7
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two packages are confusing to the user... I had to look at the code to figure out that this package is only used in GCE hosts and is a dependency to the package you should really use... google-cloud-sdk
---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index f354dde039c8..d10dcfef95e3 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -117,7 +117,7 @@ in stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Tools for the google cloud platform";
-    longDescription = "The Google Cloud SDK. This package has the programs: gcloud, gsutil, and bq";
+    longDescription = "The Google Cloud SDK for GCE hosts. Used by `google-cloud-sdk` only on GCE guests";
     sourceProvenance = with sourceTypes; [
       fromSource
       binaryNativeCode  # anthoscli and possibly more
