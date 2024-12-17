From: "David Calavera" <david.calavera@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: 1.5.0 -> 1.6.0
Date: Tue, 17 Dec 2024 22:39:06 +0000
Message-ID: <366019.patch.42e3f95aaffb@nixpkgs.nixlore.dev>
In-Reply-To: <366019@nixpkgs.nixlore.dev>
References: <366019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366019/commits/42e3f95aaffb451540b12bd4fda4dee3cb4c4581
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-lambda/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index c66e39c01baa..39f62eb1d925 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-lambda";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";
+    hash = "sha256-alUyeVPPYslv3hOGlObzkg3oLdBVvtCzR8DX9j40kOk=";
   };
 
-  cargoHash = "sha256-DoMIVpYtEHvYSW2THpZFdhoFI0zjC70hYnwnzGwkJ4Q=";
+  cargoHash = "sha256-23vng9ntY7rAVIRzOQSnjnqSQxJD0N1/HlbgeUmIY+8=";
 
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
