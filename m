From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rav1e: build with buildCAPI
Date: Sun, 16 Mar 2025 23:26:20 +0000
Message-ID: <390528.patch.f6ffcce19e71@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/f6ffcce19e71ba34459114f96685a1bf69a843fe
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rav1e/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
index 5abb1bd0b88b..7d716113e847 100644
--- a/pkgs/by-name/ra/rav1e/package.nix
+++ b/pkgs/by-name/ra/rav1e/package.nix
@@ -1,10 +1,8 @@
 {
   lib,
-  rust,
   stdenv,
   rustPlatform,
   fetchCrate,
-  cargo-c,
   nasm,
   nix-update-script,
   testers,
@@ -15,6 +13,12 @@ rustPlatform.buildRustPackage rec {
   pname = "rav1e";
   version = "0.7.1";
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
   src = fetchCrate {
     inherit pname version;
     hash = "sha256-Db7qb7HBAy6lniIiN07iEzURmbfNtuhmgJRv7OUagUM=";
@@ -23,10 +27,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-sJO40DN/Zfchg9J/7wTmO/RS88Zb6fIJ7nX4VNGe/eA=";
 
-  nativeBuildInputs = [
-    cargo-c
-    nasm
-  ];
+  buildCAPI = true;
+  dontCargoCCheck = true;
+
+  nativeBuildInputs = [ nasm ];
 
   postPatch =
     ''
@@ -44,14 +48,6 @@ rustPlatform.buildRustPackage rec {
 
   checkType = "debug";
 
-  postBuild = ''
-    ${rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
-
-  postInstall = ''
-    ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
-
   passthru = {
     tests.version = testers.testVersion { package = rav1e; };
     updateScript = nix-update-script { };
@@ -70,5 +66,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "rav1e";
+    pkgConfigModules = [ "rav1e" ];
   };
 }
