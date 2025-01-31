From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ast-grep: 0.33.1 -> 0.34.3
Date: Fri, 31 Jan 2025 07:44:55 +0000
Message-ID: <378217.patch.37b69d35c715@nixpkgs.nixlore.dev>
In-Reply-To: <378217@nixpkgs.nixlore.dev>
References: <378217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378217/commits/37b69d35c71507595458e801d61eae0f98c01412
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ast-grep/package.nix | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index 8cd89f3f13cb..fdad0f34c04d 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -12,24 +12,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ast-grep";
-  version = "0.33.1";
+  version = "0.34.3";
 
   src = fetchFromGitHub {
     owner = "ast-grep";
     repo = "ast-grep";
     tag = version;
-    hash = "sha256-p7SJhkCoo4jBDyr+Z2+qxjUwWXWpVMuXd2/DDOM7Z/Q=";
+    hash = "sha256-r82BDCncRUSmIBQFwsrKDwKEKmvGm/lKtz1rYC47Ems=";
   };
 
-  cargoHash = "sha256-aCBEL+Jx4Kk7PWsxIgpdRdI7AnUAUEtRU4+JMxQ4Swk=";
+  cargoHash = "sha256-ro2RbXDf9TsU6WdI1tGzCix+xTJVxzN38vyVZonAuUg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # error: linker `aarch64-linux-gnu-gcc` not found
-  postPatch = ''
-    rm .cargo/config.toml
-  '';
-
   cargoBuildFlags = [
     "--package ast-grep --bin ast-grep"
   ] ++ lib.optionals enableLegacySg [ "--package ast-grep --bin sg" ];
@@ -52,21 +47,6 @@ rustPlatform.buildRustPackage rec {
     ''
   );
 
-  checkFlags =
-    [
-      # disable flaky test
-      "--skip=test::test_load_parser_mac"
-
-      # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/257385)
-      # Please check if this is fixed in future updates of the package
-      "--skip=verify::test_case::tests::test_unmatching_id"
-    ]
-    ++ lib.optionals (with stdenv.hostPlatform; (isDarwin && isx86_64) || (isLinux && isAarch64)) [
-      # x86_64-darwin: source/benches/fixtures/json-mac.so\' (no such file), \'/private/tmp/nix-build-.../source/benches/fixtures/json-mac.so\' (mach-o file, but is an incompatible architecture (have \'arm64\', need \'x86_64h\' or \'x86_64\'))" })
-      # aarch64-linux: /build/source/benches/fixtures/json-linux.so: cannot open shared object file: No such file or directory"
-      "--skip=test::test_load_parser"
-      "--skip=test::test_register_lang"
-    ];
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
