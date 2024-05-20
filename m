From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ntpd-rs: add version test
Date: Mon, 20 May 2024 07:40:13 +0000
Message-ID: <313068.patch.e5faee92224c@nixpkgs.nixlore.dev>
In-Reply-To: <313068@nixpkgs.nixlore.dev>
References: <313068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313068/commits/e5faee92224cd93c7fc763a9d6393e9acf5c22ec
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ntpd-rs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
index 51fe2744439e..37026d9c5cd5 100644
--- a/pkgs/tools/networking/ntpd-rs/default.nix
+++ b/pkgs/tools/networking/ntpd-rs/default.nix
@@ -2,10 +2,12 @@
 , stdenv
 , rustPlatform
 , fetchFromGitHub
+, ntpd-rs
 , installShellFiles
 , pandoc
 , Security
 , nixosTests
+, testers
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -54,6 +56,10 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     tests = {
       nixos = lib.optionalAttrs stdenv.isLinux nixosTests.ntpd-rs;
+      version = testers.testVersion {
+        package = ntpd-rs;
+        inherit version;
+      };
     };
   };
 
