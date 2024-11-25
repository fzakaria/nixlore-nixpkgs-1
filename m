From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbb_2021_11: fix build on musl
Date: Mon, 25 Nov 2024 17:01:36 +0000
Message-ID: <359051.patch.2496c495ef93@nixpkgs.nixlore.dev>
In-Reply-To: <359051@nixpkgs.nixlore.dev>
References: <359051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359051/commits/2496c495ef93f10a46af3421819cc5583e9db2b8
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous substitution resulted in an invalid CMakeLists.txt

Change-Id: I9ad37811c76239fa1d0238c71727cda9936939f4
Signed-off-by: Yureka <yureka@cyberchaos.dev>
---
 pkgs/development/libraries/tbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
index 3ff04d6bf1ab..c5c4a6275b5b 100644
--- a/pkgs/development/libraries/tbb/default.nix
+++ b/pkgs/development/libraries/tbb/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
   postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace test/CMakeLists.txt \
-      --replace 'conformance_resumable_tasks' ""
+      --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' ""
   '';
 
   meta = with lib; {
