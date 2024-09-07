From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.4.4 -> 0.4.6
Date: Sat, 07 Sep 2024 01:00:28 +0000
Message-ID: <340229.patch.b61031ecd71f@nixpkgs.nixlore.dev>
In-Reply-To: <340229@nixpkgs.nixlore.dev>
References: <340229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340229/commits/b61031ecd71fb618ec4806db53fb318a3fe4f606
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/Cargo.lock  | 16 ++++++----------
 pkgs/by-name/uv/uv/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/uv/uv/Cargo.lock b/pkgs/by-name/uv/uv/Cargo.lock
index 3ec23b39a890..852f234bd09a 100644
--- a/pkgs/by-name/uv/uv/Cargo.lock
+++ b/pkgs/by-name/uv/uv/Cargo.lock
@@ -4452,7 +4452,7 @@ checksum = "81dfa00651efa65069b0b6b651f4aaa31ba9e3c3ce0137aaad053604ee7e0314"
 
 [[package]]
 name = "uv"
-version = "0.4.4"
+version = "0.4.6"
 dependencies = [
  "anstream",
  "anyhow",
@@ -4463,6 +4463,8 @@ dependencies = [
  "byteorder",
  "cache-key",
  "clap",
+ "ctrlc",
+ "distribution-filename",
  "distribution-types",
  "etcetera",
  "filetime",
@@ -4511,6 +4513,7 @@ dependencies = [
  "uv-configuration",
  "uv-dispatch",
  "uv-distribution",
+ "uv-extract",
  "uv-fs",
  "uv-git",
  "uv-installer",
@@ -4558,6 +4561,7 @@ dependencies = [
 name = "uv-build"
 version = "0.0.1"
 dependencies = [
+ "anstream",
  "anyhow",
  "distribution-types",
  "fs-err",
@@ -4715,7 +4719,6 @@ dependencies = [
  "distribution-filename",
  "distribution-types",
  "fs-err",
- "install-wheel-rs",
  "itertools 0.13.0",
  "markdown",
  "mimalloc",
@@ -4725,7 +4728,6 @@ dependencies = [
  "pretty_assertions",
  "pypi-types",
  "resvg",
- "rustc-hash",
  "schemars",
  "serde",
  "serde_json",
@@ -4736,20 +4738,14 @@ dependencies = [
  "tracing",
  "tracing-durations-export",
  "tracing-subscriber",
- "uv-build",
  "uv-cache",
  "uv-cli",
  "uv-client",
- "uv-configuration",
- "uv-dispatch",
- "uv-git",
  "uv-installer",
  "uv-macros",
  "uv-options-metadata",
  "uv-python",
- "uv-resolver",
  "uv-settings",
- "uv-types",
  "uv-workspace",
  "walkdir",
 ]
@@ -5209,7 +5205,7 @@ dependencies = [
 
 [[package]]
 name = "uv-version"
-version = "0.4.4"
+version = "0.4.6"
 
 [[package]]
 name = "uv-virtualenv"
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 7509d5145027..02c6e8ff0385 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "uv";
-  version = "0.4.4";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     rev = "refs/tags/${version}";
-    hash = "sha256-PhLatO4XeYFrv0DqPc0NlSGXJvLkem0pqxEcoVZddZw=";
+    hash = "sha256-TBAnKVlv6SpPy6DUdq9AQE9qrCNuRiixuy4fMzDi9Yg=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
