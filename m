From: "re:fi.64" <hello@refi64.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: Use system jemalloc
Date: Sat, 15 Feb 2025 02:32:38 +0000
Message-ID: <382205.patch.ccb1480d93f1@nixpkgs.nixlore.dev>
In-Reply-To: <382205@nixpkgs.nixlore.dev>
References: <382205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382205/commits/ccb1480d93f16c7034752798c3831d7773d8a021
X-GitHub-Login: refi64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jemalloc-sys hardcodes the build system's pagesize (#202863), making it
incompatible with systems that don't have the standard 4k page size
(such as Asahi Linux).
---
 pkgs/by-name/uv/uv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 39ca6935e304..731cfe04d77d 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -4,6 +4,9 @@
   rustPlatform,
   fetchFromGitHub,
 
+  # buildInputs
+  rust-jemalloc-sys,
+
   # nativeBuildInputs
   cmake,
   installShellFiles,
@@ -29,6 +32,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-dop61TB9w2r+our4DiKzPvw9lI07cx9bT0Ujtvhko1E=";
 
+  buildInputs = [
+    rust-jemalloc-sys
+  ];
+
   nativeBuildInputs = [
     cmake
     installShellFiles
