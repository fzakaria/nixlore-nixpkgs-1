From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] fizz: enable more tests
Date: Fri, 15 Nov 2024 16:38:13 +0000
Message-ID: <356219.patch.f88b7334eaed@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/f88b7334eaedf837cb81f08bd40e9d80543f7b61
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
