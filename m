From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.3.2 -> 2.4.4, drop inactive maintainers
Date: Tue, 05 Nov 2024 14:11:08 +0000
Message-ID: <353835.patch.3b9afaf19ceb@nixpkgs.nixlore.dev>
In-Reply-To: <353835@nixpkgs.nixlore.dev>
References: <353835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353835/commits/3b9afaf19cebbc03f907dc90a872f82166cbd5e3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 13742e1b8c4b..31fea1ab46e7 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule rec {
   pname = "goreleaser";
-  version = "2.3.2";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
-    repo = pname;
+    repo = "goreleaser";
     rev = "v${version}";
-    hash = "sha256-YKcduPxcXU1Ixexr/DxeVRfLxYdHNFcGNLbBiH6cIUU=";
+    hash = "sha256-c9fdv+lvUPMVzWzliT/ss8X/OD8s1UX22ee2bo77YwY=";
   };
 
-  vendorHash = "sha256-3gC2wZz3t6ObqAJ2g80kTrW2OEAyBptdqmN7cQKqZ/w=";
+  vendorHash = "sha256-pU64v3qQUX0T0X+AOdE/1McKMA4uOiTmGfZ87FUYl7c=";
 
   ldflags = [
     "-s"
@@ -28,6 +28,10 @@ buildGoModule rec {
     "-X main.builtBy=nixpkgs"
   ];
 
+  subPackages = [
+    "."
+  ];
+
   # tests expect the source files to be a build repo
   doCheck = false;
 
@@ -56,10 +60,8 @@ buildGoModule rec {
     description = "Deliver Go binaries as fast and easily as possible";
     homepage = "https://goreleaser.com";
     maintainers = with maintainers; [
-      c0deaddict
       sarcasticadmin
       techknowlogick
-      developer-guy
       caarlos0
     ];
     license = licenses.mit;
