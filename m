From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pb: 0.5.2 -> 0.6.0
Date: Sat, 01 Feb 2025 03:07:30 +0000
Message-ID: <378430.patch.f4684aef5730@nixpkgs.nixlore.dev>
In-Reply-To: <378430@nixpkgs.nixlore.dev>
References: <378430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378430/commits/f4684aef57303a5398cb5261e89b299142abf77d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pb/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pb/pb/package.nix b/pkgs/by-name/pb/pb/package.nix
index d765030fae8b..d9508ef6cb33 100644
--- a/pkgs/by-name/pb/pb/package.nix
+++ b/pkgs/by-name/pb/pb/package.nix
@@ -2,22 +2,20 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  pb,
 }:
 
 buildGoModule rec {
   pname = "pb";
-  version = "0.5.2";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "parseablehq";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-KedO/ngAlabuf3/NPKhutnzLphz6/VxJ+XJvADIP3PQ=";
+    repo = "pb";
+    tag = "v${version}";
+    hash = "sha256-OXxLHi7v/xJZVvxHZvJ0eH4MYrlLFxDAMT9CVG2mWTM=";
   };
 
-  vendorHash = "sha256-RAb2OvN3DF54fsVI5tRtNp1BYwB2qfYome7tj8zxxCY=";
+  vendorHash = "sha256-N6m0qvj65Ls3yQmVGw0AklsO1zs1KHdi/Y6FZRghnCs=";
 
   ldflags = [
     "-s"
@@ -27,10 +25,7 @@ buildGoModule rec {
 
   tags = [ "kqueue" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = pb;
-    command = "pb version";
-  };
+  # Version test has been removed since it requires network access.
 
   meta = {
     homepage = "https://github.com/parseablehq/pb";
