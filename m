From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] fizz: enable more tests
Date: Tue, 19 Nov 2024 15:13:51 +0000
Message-ID: <357299.patch.9fed08ebf5be@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/9fed08ebf5bed4f3220f1760417723c5a2439b60
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f88b7334eaedf837cb81f08bd40e9d80543f7b61)
---
 pkgs/by-name/fi/fizz/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 19d78dee6ead..a78218ad8d09 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -77,11 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
   preCheck =
     let
       disabledTests = [
-        # these don't work with openssl 3.x probably due to
-        # https://github.com/openssl/openssl/issues/13283
-        "DefaultCertificateVerifierTest.TestVerifySuccess"
-        "DefaultCertificateVerifierTest.TestVerifyWithIntermediates"
-
         # timing-related & flaky
         "SlidingBloomReplayCacheTest.TestTimeBucketing"
       ];
