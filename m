From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-azure-dcap-client: fix `gcc-13` build failure
Date: Sun, 11 Feb 2024 17:20:34 +0000
Message-ID: <287891.c1937814476@nixpkgs.nixlore.dev>
In-Reply-To: <287891@nixpkgs.nixlore.dev>
References: <287891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287891#issuecomment-1937814476
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The testsuite clobbered `patches` in the package. Fixed as

```diff
--- a/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
+++ b/pkgs/os-specific/linux/sgx/azure-dcap-client/test-suite.nix
@@ -9,7 +9,7 @@ sgx-azure-dcap-client.overrideAttrs (old: {
     gtest
   ];

-  patches = [
+  patches = (old.patches or []) ++ [
     ./tests-missing-includes.patch
   ];

```

Ready for review.
