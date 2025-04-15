From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosign: use finalAttrs pattern
Date: Tue, 15 Apr 2025 20:19:51 +0000
Message-ID: <398971.patch.7b851744be65@nixpkgs.nixlore.dev>
In-Reply-To: <398971@nixpkgs.nixlore.dev>
References: <398971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398971/commits/7b851744be6585845186cfbc2a04acf7dead5ae3
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cosign/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
index bba82db3d967..9c70795da08b 100644
--- a/pkgs/tools/security/cosign/default.nix
+++ b/pkgs/tools/security/cosign/default.nix
@@ -10,16 +10,16 @@
   pivKeySupport ? true,
   pkcs11Support ? true,
   testers,
-  cosign,
 }:
-buildGoModule rec {
+
+buildGoModule (finalAttrs: {
   pname = "cosign";
   version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "sigstore";
-    repo = pname;
-    rev = "v${version}";
+    repo = "cosign";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-QvU+JpIcE9EX+ehRWvs2bS2VGgGVekNX8f5+mITIwU0=";
   };
 
@@ -44,7 +44,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X sigs.k8s.io/release-utils/version.gitVersion=v${version}"
+    "-X sigs.k8s.io/release-utils/version.gitVersion=v${finalAttrs.version}"
     "-X sigs.k8s.io/release-utils/version.gitTreeState=clean"
   ];
 
@@ -69,14 +69,14 @@ buildGoModule rec {
   '';
 
   passthru.tests.version = testers.testVersion {
-    package = cosign;
+    package = finalAttrs.finalPackage;
     command = "cosign version";
-    version = "v${version}";
+    version = "v${finalAttrs.version}";
   };
 
   meta = with lib; {
     homepage = "https://github.com/sigstore/cosign";
-    changelog = "https://github.com/sigstore/cosign/releases/tag/v${version}";
+    changelog = "https://github.com/sigstore/cosign/releases/tag/v${finalAttrs.version}";
     description = "Container Signing CLI with support for ephemeral keys and Sigstore signing";
     mainProgram = "cosign";
     license = licenses.asl20;
@@ -86,4 +86,4 @@ buildGoModule rec {
       developer-guy
     ];
   };
-}
+})
