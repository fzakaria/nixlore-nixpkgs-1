From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: 2.22.0 -> 2.23.1
Date: Fri, 03 Jan 2025 08:01:43 +0000
Message-ID: <370530.patch.85b9eb95e208@nixpkgs.nixlore.dev>
In-Reply-To: <370530@nixpkgs.nixlore.dev>
References: <370530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370530/commits/85b9eb95e20896cdfff0ce6edb0701538988d09f
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/on/onefetch/package.nix           |  6 +++---
 pkgs/by-name/on/onefetch/zstd-pkg-config.patch | 11 ++++++-----
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/on/onefetch/package.nix b/pkgs/by-name/on/onefetch/package.nix
index 72c2bdbc2eac..c9ef055a1dd9 100644
--- a/pkgs/by-name/on/onefetch/package.nix
+++ b/pkgs/by-name/on/onefetch/package.nix
@@ -16,16 +16,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "onefetch";
-  version = "2.22.0";
+  version = "2.23.1";
 
   src = fetchFromGitHub {
     owner = "o2sh";
     repo = pname;
     rev = version;
-    hash = "sha256-Gk1hoC6qsLYm7DbbaRSur6GdC9yXQe+mYLUJklXIwZ4=";
+    hash = "sha256-lQxv2gwZOGtxJrXjxvjBnbl225ppSs3cVNCfePFeqEE=";
   };
 
-  cargoHash = "sha256-4YB10uj4ULhvhn+Yv0dRZO8fRxwm3lEAZ5v+MYHO7lI=";
+  cargoHash = "sha256-jDyEZaP1R1c5K+d9BQSVqy/rCEAXIrVA/68vQweSIF4=";
 
   cargoPatches = [
     # enable pkg-config feature of zstd
diff --git a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
index 51756917d6da..f7fd19998298 100644
--- a/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
+++ b/pkgs/by-name/on/onefetch/zstd-pkg-config.patch
@@ -1,8 +1,8 @@
 diff --git a/Cargo.lock b/Cargo.lock
-index dd0e3e1..5738ec1 100644
+index 839cdbc..9622d04 100644
 --- a/Cargo.lock
 +++ b/Cargo.lock
-@@ -2829,6 +2829,7 @@ dependencies = [
+@@ -2819,6 +2819,7 @@ dependencies = [
   "tokei",
   "typetag",
   "winres",
@@ -11,11 +11,12 @@ index dd0e3e1..5738ec1 100644
  
  [[package]]
 diff --git a/Cargo.toml b/Cargo.toml
-index a0a2777..ad146cb 100644
+index 79cbb8c..410a969 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -65,6 +65,7 @@ time-humanize = { version = "0.1.3", features = ["time"] }
- tokei = "12.1.2"
+@@ -68,6 +68,7 @@ time = { version = "0.3.37", features = ["formatting"] }
+ time-humanize = { version = "0.1.3", features = ["time"] }
+ tokei = "13.0.0-alpha.7"
  typetag = "0.2"
 +zstd = { version = "*", features = ["pkg-config"] }
  
