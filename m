From: "Michael Dormann" <michael.c.dormann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-tui: 0.3.0 -> 0.3.2
Date: Fri, 30 Aug 2024 17:57:18 +0000
Message-ID: <338442.patch.ed22b9d67d67@nixpkgs.nixlore.dev>
In-Reply-To: <338442@nixpkgs.nixlore.dev>
References: <338442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338442/commits/ed22b9d67d672da3337ed6284ebd9b4e5753486d
X-GitHub-Login: MichaelCDormann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-tui/Cargo.lock  | 18 +++++++++++++-----
 pkgs/by-name/ro/roon-tui/package.nix |  4 ++--
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ro/roon-tui/Cargo.lock b/pkgs/by-name/ro/roon-tui/Cargo.lock
index fa20b80d0bd7..b92893cbc2fc 100644
--- a/pkgs/by-name/ro/roon-tui/Cargo.lock
+++ b/pkgs/by-name/ro/roon-tui/Cargo.lock
@@ -608,6 +608,12 @@ dependencies = [
  "windows-sys 0.48.0",
 ]
 
+[[package]]
+name = "num-conv"
+version = "0.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
+
 [[package]]
 name = "num-traits"
 version = "0.2.17"
@@ -834,7 +840,7 @@ dependencies = [
 
 [[package]]
 name = "roon-tui"
-version = "0.3.0"
+version = "0.3.2"
 dependencies = [
  "any_ascii",
  "chrono",
@@ -1075,13 +1081,14 @@ dependencies = [
 
 [[package]]
 name = "time"
-version = "0.3.30"
+version = "0.3.36"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c4a34ab300f2dee6e562c10a046fc05e358b29f9bf92277f30c3c8d82275f6f5"
+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
 dependencies = [
  "deranged",
  "itoa",
  "libc",
+ "num-conv",
  "num_threads",
  "powerfmt",
  "serde",
@@ -1097,10 +1104,11 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
 
 [[package]]
 name = "time-macros"
-version = "0.2.15"
+version = "0.2.18"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "4ad70d68dba9e1f8aceda7aa6711965dfec1cac869f311a51bd08b3a2ccbce20"
+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
 dependencies = [
+ "num-conv",
  "time-core",
 ]
 
diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
index 6964f46eda32..5f3157cd70bd 100644
--- a/pkgs/by-name/ro/roon-tui/package.nix
+++ b/pkgs/by-name/ro/roon-tui/package.nix
@@ -5,13 +5,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "roon-tui";
-  version = "0.3.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "TheAppgineer";
     repo = "roon-tui";
     rev = version;
-    hash = "sha256-rwZPUa6NyKs+jz0+JQC0kSrw0T/EL+ms2m+AzHvrI7o=";
+    hash = "sha256-ocPSqj9/xJ2metetn6OY+IEFWysbstPmh2N5Jd8NDPM=";
   };
 
   cargoLock = {
