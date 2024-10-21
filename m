From: "wilhelmines" <mail@aesz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Formated package.nix
Date: Mon, 21 Oct 2024 14:25:17 +0000
Message-ID: <350252.patch.6f272cf6e019@nixpkgs.nixlore.dev>
In-Reply-To: <350252@nixpkgs.nixlore.dev>
References: <350252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350252/commits/6f272cf6e01912911f36ea4cb25cd1778dfae711
X-GitHub-Login: wilhelmines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 41 ++++++++++++++++----------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index a6673d889169..e65333244dc0 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -1,4 +1,7 @@
-{ lib, fetchFromGitHub, rustPlatform
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -9,10 +12,10 @@ rustPlatform.buildRustPackage rec {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     rev = "a1896bc1e639ec46bd00f89bffaba9181614515a"; # When updating: Replace with long commit hash of new version
-    hash = "sha256-oyTsL+oqpYxIlG7C7yS94TY8c8v15NbQ/U3fJdEEVDQ=" ; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
+    hash = "sha256-oyTsL+oqpYxIlG7C7yS94TY8c8v15NbQ/U3fJdEEVDQ="; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
   };
 
-  cargoHash = "sha256-SeTDfxoIVTWXI1miolHthIhgBWDtFtPEMWGjmFl/f4o=" ; # When updating: Same as above
+  cargoHash = "sha256-SeTDfxoIVTWXI1miolHthIhgBWDtFtPEMWGjmFl/f4o="; # When updating: Same as above
 
   checkFlags = [
     # Skip tests that require network access
@@ -23,19 +26,25 @@ rustPlatform.buildRustPackage rec {
     "--skip utils::io::data_reader_http"
     "--skip utils::io::data_reader_http::tests::read_range_git"
     "--skip utils::io::data_reader_http::tests::read_range_googleapis"
-   ];
+  ];
 
   meta = with lib; {
-      description = "VersaTiles - A toolbox for converting, checking and serving map tiles in various formats.";
-      longDescription = ''
-        VersaTiles is a Rust-based project designed for processing and serving tile data efficiently.
-        It supports multiple tile formats and offers various functionalities for handling tile data.
-      '';
-      homepage = "https://versatiles.org/";
-      downloadPage = "https://github.com/versatiles-org/versatiles-rs";
-      license = licenses.mit;
-      maintainers = with maintainers;[ wilhelmines ];
-      mainProgram = "versatiles";
-      platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" "x86_64-windows" ];
-    };
+    description = "VersaTiles - A toolbox for converting, checking and serving map tiles in various formats.";
+    longDescription = ''
+      VersaTiles is a Rust-based project designed for processing and serving tile data efficiently.
+      It supports multiple tile formats and offers various functionalities for handling tile data.
+    '';
+    homepage = "https://versatiles.org/";
+    downloadPage = "https://github.com/versatiles-org/versatiles-rs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ wilhelmines ];
+    mainProgram = "versatiles";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "x86_64-windows"
+    ];
+  };
 }
