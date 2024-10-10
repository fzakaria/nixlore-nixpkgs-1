From: "Hugo McNally" <hugo.mcnally@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sv-lang: updated to version 6.0
Date: Thu, 10 Oct 2024 17:03:36 +0000
Message-ID: <347772.patch.32dd5fab293b@nixpkgs.nixlore.dev>
In-Reply-To: <347772@nixpkgs.nixlore.dev>
References: <347772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347772/commits/32dd5fab293b139926b0dac56a33c589aa89e9d3
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 .../science/electronics/sv-lang/default.nix   | 29 ++++---------------
 2 files changed, 8 insertions(+), 23 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index e802470e7a04..79876fef2a3f 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -681,6 +681,8 @@
 - `services.localtimed.enable = true` will now set `time.timeZone = null`.
   This is to avoid silently shadowing a user's explicitly defined timezone without recognition on the user's part.
 
+- `sv-lang` has been updated from version 3.0 to 6.0.
+
 ## Detailed migration information {#sec-release-24.11-migration}
 
 ### `sound` options removal {#sec-release-24.11-migration-sound}
diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
index 928cf3059385..0fb9f5fb7de2 100644
--- a/pkgs/applications/science/electronics/sv-lang/default.nix
+++ b/pkgs/applications/science/electronics/sv-lang/default.nix
@@ -5,36 +5,18 @@
 , catch2_3
 , cmake
 , ninja
-, fmt_9
+, fmt_10
 , python3
 }:
-
-let
-  # dependency for this library has been removed in master (i.e. next release)
-  unordered_dense = stdenv.mkDerivation rec {
-    version = "2.0.1";
-    pname = "unordered_dense";
-    src = fetchFromGitHub {
-      owner = "martinus";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "sha256-9zlWYAY4lOQsL9+MYukqavBi5k96FvglRgznLIwwRyw=";
-    };
-    nativeBuildInputs = [
-      cmake
-    ];
-  };
-
-in
 stdenv.mkDerivation rec {
   pname = "sv-lang";
-  version = "3.0";
+  version = "6.0";
 
   src = fetchFromGitHub {
     owner = "MikePopoloski";
     repo = "slang";
     rev = "v${version}";
-    sha256 = "sha256-v2sStvukLFMRXGeATxvizmnwEPDE4kwnS06n+37OrJA=";
+    sha256 = "sha256-mT8sfUz0H4jWM/SkV/uW4kmVKE9UQy6XieG65yJvIA8=";
   };
 
   cmakeFlags = [
@@ -43,6 +25,7 @@ stdenv.mkDerivation rec {
     "-DCMAKE_INSTALL_LIBDIR=lib"
 
     "-DSLANG_INCLUDE_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DSLANG_USE_MIMALLOC=OFF"
   ];
 
   nativeBuildInputs = [
@@ -55,9 +38,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    unordered_dense
+    catch2_3
     boost182
-    fmt_9
+    fmt_10
   ];
 
   # TODO: a mysterious linker error occurs when building the unittests on darwin.
