From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rye: 0.40.0 -> 0.41.0
Date: Sun, 29 Sep 2024 19:58:26 +0000
Message-ID: <345351.patch.d2bdabd771ab@nixpkgs.nixlore.dev>
In-Reply-To: <345351@nixpkgs.nixlore.dev>
References: <345351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345351/commits/d2bdabd771ab8ed09dedab8a7ac602c72c109ab9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mitsuhiko/rye/compare/refs/tags/0.40.0...0.41.0

Changelog: https://github.com/mitsuhiko/rye/releases/tag/0.41.0
---
 pkgs/by-name/ry/rye/Cargo.lock  | 2 +-
 pkgs/by-name/ry/rye/package.nix | 6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ry/rye/Cargo.lock b/pkgs/by-name/ry/rye/Cargo.lock
index 1d828aa7aeca..615c6cb0f08b 100644
--- a/pkgs/by-name/ry/rye/Cargo.lock
+++ b/pkgs/by-name/ry/rye/Cargo.lock
@@ -1819,7 +1819,7 @@ dependencies = [
 
 [[package]]
 name = "rye"
-version = "0.40.0"
+version = "0.41.0"
 dependencies = [
  "age",
  "anyhow",
diff --git a/pkgs/by-name/ry/rye/package.nix b/pkgs/by-name/ry/rye/package.nix
index 7a6f0c18d231..e85172823324 100644
--- a/pkgs/by-name/ry/rye/package.nix
+++ b/pkgs/by-name/ry/rye/package.nix
@@ -20,13 +20,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rye";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "mitsuhiko";
     repo = "rye";
     rev = "refs/tags/${version}";
-    hash = "sha256-EfmHCjDwpnxkKCxX1clFp1HxzlnJYkWscLMPonhOXOA=";
+    hash = "sha256-JpCa+7SwShfVM4Z+uPo7W2bCEf1QYHxClE/LgGSyFY0=";
   };
 
   cargoLock = {
@@ -87,12 +87,14 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_empty_sync"
     "--skip=test_exclude_hashes"
     "--skip=test_fetch"
+    "--skip=test_generate_hashes"
     "--skip=test_init_default"
     "--skip=test_init_lib"
     "--skip=test_init_script"
     "--skip=test_lint_and_format"
     "--skip=test_list_never_overwrite"
     "--skip=test_list_not_rye_managed"
+    "--skip=test_lockfile"
     "--skip=test_publish_outside_project"
     "--skip=test_version"
   ];
