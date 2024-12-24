From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snyk: pin Node 20
Date: Tue, 24 Dec 2024 13:33:32 +0000
Message-ID: <367914.patch.543967be0e83@nixpkgs.nixlore.dev>
In-Reply-To: <367914@nixpkgs.nixlore.dev>
References: <367914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367914/commits/543967be0e8384885357e0b2b5f3f0424475a1be
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snyk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index de9ae70d9a4a..72899b1198f3 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   testers,
   snyk,
+  nodejs_20,
 }:
 
 let
@@ -34,6 +35,8 @@ buildNpmPackage {
       stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
     ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
 
+  nodejs = nodejs_20;
+
   npmBuildScript = "build:prod";
 
   passthru.tests.version = testers.testVersion {
