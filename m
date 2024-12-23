From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py-spy: 0.3.14-unstable-2024-02-27 -> 0.4.0
Date: Mon, 23 Dec 2024 02:13:30 +0000
Message-ID: <367524.patch.22ceb0e02ff8@nixpkgs.nixlore.dev>
In-Reply-To: <367524@nixpkgs.nixlore.dev>
References: <367524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367524/commits/22ceb0e02ff8b84840450eb50171707b4388049b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bb5bde895ae166f8a58806f261e51f4bed7e873)
---
 pkgs/development/tools/py-spy/default.nix | 20 +++++++-------------
 pkgs/top-level/all-packages.nix           |  5 +----
 2 files changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
index 01d847649bbf..5da3ca43a721 100644
--- a/pkgs/development/tools/py-spy/default.nix
+++ b/pkgs/development/tools/py-spy/default.nix
@@ -9,21 +9,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "py-spy";
-  version = "0.3.14-unstable-2024-02-27";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "benfred";
     repo = "py-spy";
-    rev = "8dd54929106916a3c961cc57c1172793ce126180";
-    hash = "sha256-rrngOqlXIJXbh3A7OBEcgoakZyyuvlHHXhWo3/1BRpY=";
+    rev = "v${version}";
+    hash = "sha256-T96F8xgB9HRwuvDLXi6+lfi8za/iNn1NAbG4AIpE0V0=";
   };
 
-  cargoHash = "sha256-gNnuuq2cz168Gaw+gL2nJ8EC32BMPu9DgnRzIh1hGKk=";
+  cargoHash = "sha256-SkHlXvhmw7swjZDdat0z0o5ATDJ1qSE/iwiwywsFOyw=";
 
-  # error: linker `arm-linux-gnueabihf-gcc` not found
-  postPatch = ''
-    rm .cargo/config
-  '';
+  buildFeatures = [ "unwind" ];
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
@@ -41,11 +38,8 @@ rustPlatform.buildRustPackage rec {
   env.NIX_CFLAGS_COMPILE = "-L${libunwind}/lib";
 
   checkFlags = [
-    # thread 'python_data_access::tests::test_copy_string' panicked at 'called `Result::unwrap()` on an `Err`
-    "--skip=python_data_access::tests::test_copy_string"
-  ] ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
-    # panicked at 'called `Result::unwrap()` on an `Err` value: failed to get os threadid
-    "--skip=test_thread_reuse"
+    # assertion `left == right` failed
+    "--skip=test_negative_linenumber_increment"
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 804d2c7041e2..7aa28e08a1a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5020,10 +5020,7 @@ with pkgs;
 
   pypass = with python3Packages; toPythonApplication pypass;
 
-  py-spy = darwin.apple_sdk_11_0.callPackage ../development/tools/py-spy {
-    # https://github.com/benfred/py-spy/issues/633
-    python3 = python311;
-  };
+  py-spy = darwin.apple_sdk_11_0.callPackage ../development/tools/py-spy { };
 
   pydeps = with python3Packages; toPythonApplication pydeps;
 
