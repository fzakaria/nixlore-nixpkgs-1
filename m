From: "David Calavera" <david.calavera@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: 1.5.0 -> 1.6.1
Date: Sat, 21 Dec 2024 18:17:28 +0000
Message-ID: <367177.patch.1987668c4b06@nixpkgs.nixlore.dev>
In-Reply-To: <367177@nixpkgs.nixlore.dev>
References: <367177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367177/commits/1987668c4b06162d5fb751bf1fbd2751db90eef7
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-lambda/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index c66e39c01baa..a3f1d083d9bc 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-lambda";
-  version = "1.5.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";
+    hash = "sha256-O4yJ+6Uk4dHjCDp28JbUtL/B+v9JJEGkinZ4MsIpjUk=";
   };
 
-  cargoHash = "sha256-DoMIVpYtEHvYSW2THpZFdhoFI0zjC70hYnwnzGwkJ4Q=";
+  cargoHash = "sha256-vK37S5hLuHYimTljo0i6iRq2kt/r0kZ6Uqw2wQMhSGc=";
 
   nativeCheckInputs = [ cacert ];
 
@@ -42,11 +42,6 @@ rustPlatform.buildRustPackage rec {
       Security
     ];
 
-  checkFlags = [
-    # Tests disabled because they access the network.
-    "--skip=test_download_example"
-  ];
-
   # Remove files that don't make builds reproducible:
   # - Remove build.rs file that adds the build date to the version.
   # - Remove cargo_lambda.rs that contains tests that reach the network.
