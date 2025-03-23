From: "reedrw" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shticker-book-unwritten-unwrapped: 1.2.0 -> 1.3.0
Date: Sun, 23 Mar 2025 00:57:25 +0000
Message-ID: <392239.patch.e14f317ac70a@nixpkgs.nixlore.dev>
In-Reply-To: <392239@nixpkgs.nixlore.dev>
References: <392239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392239/commits/e14f317ac70a7e71a68ef1f3eccd1387c1eeb51d
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shticker-book-unwritten-unwrapped/package.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix b/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
index 83b103a2cb3a..0afae7122057 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
@@ -4,19 +4,23 @@
   pkg-config,
   openssl,
   lib,
+
+  withSecretStore ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shticker-book-unwritten";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "shticker_book_unwritten";
-    hash = "sha256-jI2uL8tMUmjZ5jPkCV2jb98qtKwi9Ti4NVCPfuO3iB4=";
+    hash = "sha256-ncS0vn89PEYA7aRzXEfJMa2UR1EH31eka7BdksnGHtw=";
   };
 
-  cargoHash = "sha256-0eumZoAL8/nkeFS+sReCAYKHiXiqZHfdC/9Ao5U6/SQ=";
+  cargoHash = "sha256-6n3IsuLWnOef5bPm/i+BjWX+zQElBorr1qy/z+c+5jM=";
+
+  buildFeatures = lib.optionals withSecretStore [ "secret-store" ];
 
   nativeBuildInputs = [ pkg-config ];
 
