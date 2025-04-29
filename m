From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gucci: 1.6.10 -> 1.9.0
Date: Tue, 29 Apr 2025 14:30:42 +0000
Message-ID: <402838.patch.103ce783fc3c@nixpkgs.nixlore.dev>
In-Reply-To: <402838@nixpkgs.nixlore.dev>
References: <402838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402838/commits/103ce783fc3cd5331f3b3f990b5887019650a7f7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noqcks/gucci/compare/refs/tags/v1.6.10...refs/tags/v1.9.0
---
 pkgs/by-name/gu/gucci/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gu/gucci/package.nix b/pkgs/by-name/gu/gucci/package.nix
index 4660c1a97ba5..87f8d7cbfd4c 100644
--- a/pkgs/by-name/gu/gucci/package.nix
+++ b/pkgs/by-name/gu/gucci/package.nix
@@ -6,23 +6,23 @@
   gucci,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gucci";
-  version = "1.6.10";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "noqcks";
     repo = "gucci";
-    tag = version;
-    sha256 = "sha256-bwPQQtaPHby96C5ZHZhBTok+m8GPPS40U1CUPVYqCa4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CL4Vn3DP40tBBejN28iQSIV+2GtHwl7IS8zVJ5wcqwY=";
   };
 
-  vendorHash = "sha256-/4OnbtxxhXQnmSV6UbjgzXdL7szhL9rKiG5BR8FsyqI=";
+  vendorHash = "sha256-+0pq2lbwfvWdAiz7nONrmlRRxS886B+wieoMeuxLUtM=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.AppVersion=${version}"
+    "-X main.AppVersion=${finalAttrs.version}"
   ];
 
   passthru.tests.version = testers.testVersion {
@@ -38,11 +38,11 @@ buildGoModule rec {
     "-skip=^TestIntegration"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple CLI templating tool written in golang";
     mainProgram = "gucci";
     homepage = "https://github.com/noqcks/gucci";
-    license = licenses.mit;
-    maintainers = with maintainers; [ braydenjw ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ braydenjw ];
   };
-}
+})
