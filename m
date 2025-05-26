From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccextractor: 0.94-unstable-2024-08-12 -> 0.94-unstable-2025-05-20
Date: Mon, 26 May 2025 10:30:33 +0000
Message-ID: <411079.patch.c66d31a70a47@nixpkgs.nixlore.dev>
In-Reply-To: <411079@nixpkgs.nixlore.dev>
References: <411079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411079/commits/c66d31a70a4764eecb1236da6174bbd38eac2822
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccextractor/package.nix           | 8 ++++----
 pkgs/by-name/cc/ccextractor/use-rsmpeg-0.15.patch | 7 +++----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
index 7c8fbb886b86..923490264df7 100644
--- a/pkgs/by-name/cc/ccextractor/package.nix
+++ b/pkgs/by-name/cc/ccextractor/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccextractor";
-  version = "0.94-unstable-2024-08-12";
+  version = "0.94-unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "CCExtractor";
     repo = "ccextractor";
-    rev = "92f2ce0fa026b01fb07db6751210e6bd8c8944d3";
-    hash = "sha256-bp7T9uJK4bauR2Co4lKqqnM6oGa3WZ+1toEKmzOx4mI=";
+    rev = "407d0f4e93611c5b0ceb14b7fc01d4a4c2e90433";
+    hash = "sha256-BfsQmCNB4HRafqJ3pC2ECiwhOgwKuIqiLjr2/bvHr7Q=";
   };
 
   patches = [
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
     patches = [ ./use-rsmpeg-0.15.patch ];
-    hash = "sha256-7v3gQghByUDWZLJRRGa/7X2ivUumirq6BbexNQcCXCk=";
+    hash = "sha256-68Y8nzPHxhVIRHoPXOy9tc71177lCBuOf//z3cqyDGQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/cc/ccextractor/use-rsmpeg-0.15.patch b/pkgs/by-name/cc/ccextractor/use-rsmpeg-0.15.patch
index 89af3884639d..2f5fe1eac532 100644
--- a/pkgs/by-name/cc/ccextractor/use-rsmpeg-0.15.patch
+++ b/pkgs/by-name/cc/ccextractor/use-rsmpeg-0.15.patch
@@ -34,10 +34,9 @@ index 4c1e73dcf0..68502915dc 100644
 +++ b/src/rust/Cargo.toml
 @@ -15,7 +15,7 @@
  env_logger = "0.8.4"
- iconv = "0.1.1"
- palette = "0.6.0"
--rsmpeg = { version = "0.14.1", optional = true, features = [
+ palette = "0.6.1"
+-rsmpeg = { version = "0.14.2", optional = true, features = [
 +rsmpeg = { version = "0.15.1", optional = true, features = [
      "link_system_ffmpeg",
  ] }
- tesseract-sys = { version = "0.5.14", optional = true, default-features = false }
+ tesseract-sys = { version = "0.5.15", optional = true, default-features = false }
