From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "jq: disable failing time conversion test on 32 bit"
Date: Wed, 25 Jun 2025 22:46:47 +0000
Message-ID: <420063.patch.9d1074c857aa@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063/commits/9d1074c857aa931afb20f6bcb47cf3f83c342c89
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary now that we use 64-bit time.

This reverts commit c6c2299d94a49d9833d96b6804fce3f6d1cfe04b.
---
 .../disable-end-of-epoch-conversion-test.patch   | 16 ----------------
 pkgs/by-name/jq/jq/package.nix                   |  9 ---------
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch

diff --git a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch b/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
deleted file mode 100644
index 570d443db12f..000000000000
--- a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/tests/optional.test b/tests/optional.test
-index 2623731..85bc9e9 100644
---- a/tests/optional.test
-+++ b/tests/optional.test
-@@ -12,11 +12,6 @@ last(range(365 * 67)|("1970-03-01T01:02:03Z"|strptime("%Y-%m-%dT%H:%M:%SZ")|mkti
- null
- [2037,1,11,1,2,3,3,41]
- 
--# Regression test for #3276
--fromdate
--"2038-01-19T03:14:08Z"
--2147483648
--
- # %e is not available on mingw/WIN32
- strftime("%A, %B %e, %Y")
- 1435677542.822351
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 5d3a7c3aa975..074e24725fc6 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -30,15 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  # tortured syntax to avoid rebuilds
-  # needed because epoch conversion test here is right at the end of 32 bit integer space
-  # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
-  # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferrable, but breaks with dynamic linking,
-  # unless done globally in stdenv for all of 32 bit.
-  ${if stdenv.hostPlatform.is32bit then "patches" else null} = [
-    ./disable-end-of-epoch-conversion-test.patch
-  ];
-
   # https://github.com/jqlang/jq/issues/2871
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace Makefile.am --replace-fail "tests/mantest" "" --replace-fail "tests/optionaltest" ""
