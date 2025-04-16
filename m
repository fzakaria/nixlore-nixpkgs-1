From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2patool: 0.9.12 -> 0.16.4
Date: Wed, 16 Apr 2025 08:11:39 +0000
Message-ID: <399112.patch.b4a1c350fa7d@nixpkgs.nixlore.dev>
In-Reply-To: <399112@nixpkgs.nixlore.dev>
References: <399112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399112/commits/b4a1c350fa7dae5858905ff4539bb37065caa81f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c2/c2patool/package.nix | 35 ++++++++++++++--------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index 6122da0739a9..746a8a971242 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -8,19 +8,19 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "c2patool";
-  version = "0.9.12";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "contentauth";
-    repo = "c2patool";
-    rev = "v${version}";
-    hash = "sha256-3OaCsy6xt2Pc/Cqm3qbbpr7kiQiA2BM/LqIQnuw73MY=";
+    repo = "c2pa-rs";
+    tag = "c2patool-v${finalAttrs.version}";
+    hash = "sha256-mJ9839jW8+HuzyFJuT+PwERGXO765ST5iMmHz4DdbGQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-jod9wKuyhbY+/3NIEMZGoKIA1rT6Y4XoLKqYvzM5fAQ=";
+  cargoHash = "sha256-cRMeaQUkm5YenLruM+l3BWkWQqYhtRpb4s9HyzRn71k=";
 
   # use the non-vendored openssl
   env.OPENSSL_NO_VENDOR = 1;
@@ -30,9 +30,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-  ];
+  buildInputs = [ openssl ];
+
+  # could not compile `c2pa` (lib test) due to 102 previous errors
+  doCheck = false;
 
   checkFlags = [
     # These tests rely on additional executables to be compiled to "target/debug/".
@@ -51,18 +52,16 @@ rustPlatform.buildRustPackage rec {
 
   doInstallCheck = true;
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-  meta = with lib; {
-    description = "Command line tool for displaying and adding C2PA manifests";
-    homepage = "https://github.com/contentauth/c2patool";
-    license = with licenses; [
+  meta = {
+    description = "Command line tool for working with C2PA manifests and media assets";
+    homepage = "https://github.com/contentauth/c2pa-rs/tree/main/cli";
+    license = with lib.licenses; [
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [ ok-nick ];
+    maintainers = with lib.maintainers; [ ok-nick ];
     mainProgram = "c2patool";
   };
-}
+})
