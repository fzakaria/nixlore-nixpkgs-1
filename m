From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: 4.2.0 -> 4.3.2
Date: Tue, 29 Apr 2025 03:17:11 +0000
Message-ID: <402717.patch.91b26cda5a56@nixpkgs.nixlore.dev>
In-Reply-To: <402717@nixpkgs.nixlore.dev>
References: <402717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402717/commits/91b26cda5a56b9f592a1b854331493c747a7c33a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hairyhenderson/gomplate/compare/refs/tags/v4.2.0...refs/tags/v4.3.2

Changelog: https://github.com/hairyhenderson/gomplate/releases/tag/v4.3.2
---
 pkgs/by-name/go/gomplate/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/go/gomplate/package.nix b/pkgs/by-name/go/gomplate/package.nix
index 18c7577844a2..f8baaa8bff23 100644
--- a/pkgs/by-name/go/gomplate/package.nix
+++ b/pkgs/by-name/go/gomplate/package.nix
@@ -4,22 +4,22 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gomplate";
-  version = "4.2.0";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "hairyhenderson";
     repo = "gomplate";
-    tag = "v${version}";
-    hash = "sha256-PupwL0VzZiWz+96Mv1o6QSmj7iLyvVIQMcdRlGqmpRs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-94zZuig/AN/UzZx66YbrkBX2Nq+/gPLXlcOz1ar8weE=";
   };
 
-  vendorHash = "sha256-1BOrffMtYz/cEsVaMseZQJlGsAdax+c1CvebwP8jaL4=";
+  vendorHash = "sha256-AS69mXZ5Faedj1cv7bfOfBfvdMQrCH1o9p6UN/O8ZLs=";
 
   ldflags = [
     "-s"
-    "-X github.com/${src.owner}/${pname}/v4/version.Version=${version}"
+    "-X github.com/${finalAttrs.src.owner}/${finalAttrs.pname}/v4/version.Version=${finalAttrs.version}"
   ];
 
   preCheck = ''
@@ -27,6 +27,7 @@ buildGoModule rec {
     rm net/net_test.go \
       internal/tests/integration/datasources_blob_test.go \
       internal/tests/integration/datasources_git_test.go \
+      internal/tests/integration/test_ec2_utils_test.go \
       render_test.go
     # some tests rely on external tools we'd rather not depend on
     rm internal/tests/integration/datasources_consul_test.go \
@@ -37,15 +38,15 @@ buildGoModule rec {
     rm $out/bin/gen
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Flexible commandline tool for template rendering";
     mainProgram = "gomplate";
     homepage = "https://gomplate.ca/";
-    changelog = "https://github.com/hairyhenderson/gomplate/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/hairyhenderson/gomplate/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       ris
       jlesquembre
     ];
   };
-}
+})
