From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python313Packages.dnspython: don't run tests that connect to internet"
Date: Sat, 21 Dec 2024 20:44:11 +0000
Message-ID: <367208.patch.e03546c4a1e5@nixpkgs.nixlore.dev>
In-Reply-To: <367208@nixpkgs.nixlore.dev>
References: <367208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367208/commits/e03546c4a1e51012b9922c540135ca0aae83fe09
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4bd2716b3a6eeb3e0cecd5ee6e742ee262dd179c.

commit is now redundant as 2fe42ec2da6fc604dc3a47f6f7c921c9431f01ad also
sets NO_INTERNET=1
---
 pkgs/development/python-modules/dnspython/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index b7b1f3a2ccc6..f817d78437d4 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   aioquic,
   buildPythonPackage,
@@ -56,11 +55,6 @@ buildPythonPackage rec {
 
   checkInputs = [ cacert ] ++ optional-dependencies.DNSSEC;
 
-  # don't run live tests
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NO_INTERNET = 1;
-  };
-
   disabledTests = [
     # dns.exception.SyntaxError: protocol not found
     "test_misc_good_WKS_text"
