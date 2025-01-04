From: "Herrington Darkholme" <2883231+HerringtonDarkholme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ast-grep: remove outdated flaky test
Date: Sat, 04 Jan 2025 22:09:09 +0000
Message-ID: <370994.patch.b267c9ae9a26@nixpkgs.nixlore.dev>
In-Reply-To: <370994@nixpkgs.nixlore.dev>
References: <370994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370994/commits/b267c9ae9a267d8277c4978488730a6d95ac2d80
X-GitHub-Login: HerringtonDarkholme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously two wrong test cases creeped into the release version of ast-grep. Now the two errors have been fixed so there is no need to add these skipping.
---
 pkgs/by-name/as/ast-grep/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index 1310bf9ab1ff..29d6e5a0b9a5 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -34,15 +34,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   checkFlags =
-    [
-      # disable flaky test
-      "--skip=test::test_load_parser_mac"
-
-      # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/257385)
-      # Please check if this is fixed in future updates of the package
-      "--skip=verify::test_case::tests::test_unmatching_id"
-    ]
-    ++ lib.optionals (with stdenv.hostPlatform; (isDarwin && isx86_64) || (isLinux && isAarch64)) [
+    lib.optionals (with stdenv.hostPlatform; (isDarwin && isx86_64) || (isLinux && isAarch64)) [
       # x86_64-darwin: source/benches/fixtures/json-mac.so\' (no such file), \'/private/tmp/nix-build-.../source/benches/fixtures/json-mac.so\' (mach-o file, but is an incompatible architecture (have \'arm64\', need \'x86_64h\' or \'x86_64\'))" })
       # aarch64-linux: /build/source/benches/fixtures/json-linux.so: cannot open shared object file: No such file or directory"
       "--skip=test::test_load_parser"
