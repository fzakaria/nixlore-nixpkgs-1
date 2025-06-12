From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] coredns: 1.11.3 -> 1.12.1
Date: Thu, 12 Jun 2025 00:52:24 +0000
Message-ID: <416006.patch.9ae900693a1b@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006/commits/9ae900693a1b8e68b31f0aa36683a4d07ae6e488
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coredns/coredns/releases/tag/v1.12.1
---
 pkgs/by-name/co/coredns/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 109b6ac2ec76..17a15b895a29 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
   nixosTests,
   externalPlugins ? [ ],
-  vendorHash ? "sha256-mp+0/DQTNsgAZTnLqcQq1HVLAfKr5vUGYSZlIvM7KpE=",
+  vendorHash ? "sha256-i4eQ7LwkLTfFxRUlZ68qdtqrj2k+aWNQevyhU4Iv2lw=",
 }:
 
 let
@@ -14,13 +14,13 @@ let
 in
 buildGoModule rec {
   pname = "coredns";
-  version = "1.11.3";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "coredns";
     repo = "coredns";
     rev = "v${version}";
-    sha256 = "sha256-8LZMS1rAqEZ8k1IWSRkQ2O650oqHLP0P31T8oUeE4fw=";
+    sha256 = "sha256-ALGQWUUvSGXbsOoLW5e62lPv3JU5WvJMeZYkEWiRhu4=";
   };
 
   inherit vendorHash;
@@ -95,16 +95,17 @@ buildGoModule rec {
   postPatch =
     ''
       substituteInPlace test/file_cname_proxy_test.go \
-        --replace "TestZoneExternalCNAMELookupWithProxy" \
-                  "SkipZoneExternalCNAMELookupWithProxy"
+        --replace-fail \
+          "TestZoneExternalCNAMELookupWithProxy" \
+          "SkipZoneExternalCNAMELookupWithProxy"
 
       substituteInPlace test/readme_test.go \
-        --replace "TestReadme" "SkipReadme"
+        --replace-fail "TestReadme" "SkipReadme"
 
       # this test fails if any external plugins were imported.
       # it's a lint rather than a test of functionality, so it's safe to disable.
       substituteInPlace test/presubmit_test.go \
-        --replace "TestImportOrdering" "SkipImportOrdering"
+        --replace-fail "TestImportOrdering" "SkipImportOrdering"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # loopback interface is lo0 on macos
@@ -112,7 +113,7 @@ buildGoModule rec {
 
       # test is apparently outdated but only exhibits this on darwin
       substituteInPlace test/corefile_test.go \
-        --replace "TestCorefile1" "SkipCorefile1"
+        --replace-fail "TestCorefile1" "SkipCorefile1"
     '';
 
   postInstall = ''
