From: "reedrw" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shticker-book-unwritten-unwrapped: init at 1.2.0
Date: Sun, 23 Mar 2025 00:57:24 +0000
Message-ID: <392239.patch.dfc1d5dbbf0b@nixpkgs.nixlore.dev>
In-Reply-To: <392239@nixpkgs.nixlore.dev>
References: <392239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392239/commits/dfc1d5dbbf0b5458d399459af8fa7d2be891a718
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 33 +++++++++++++++++++
 .../sh/shticker-book-unwritten/package.nix    |  6 +---
 .../sh/shticker-book-unwritten/unwrapped.nix  | 23 -------------
 3 files changed, 34 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix

diff --git a/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix b/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
new file mode 100644
index 000000000000..83b103a2cb3a
--- /dev/null
+++ b/pkgs/by-name/sh/shticker-book-unwritten-unwrapped/package.nix
@@ -0,0 +1,33 @@
+{
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  openssl,
+  lib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shticker-book-unwritten";
+  version = "1.2.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    crateName = "shticker_book_unwritten";
+    hash = "sha256-jI2uL8tMUmjZ5jPkCV2jb98qtKwi9Ti4NVCPfuO3iB4=";
+  };
+
+  cargoHash = "sha256-0eumZoAL8/nkeFS+sReCAYKHiXiqZHfdC/9Ao5U6/SQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    description = "Minimal CLI launcher for the Toontown Rewritten MMORPG";
+    mainProgram = "shticker_book_unwritten";
+    homepage = "https://github.com/JonathanHelianthicusDoe/shticker_book_unwritten";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.reedrw ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/sh/shticker-book-unwritten/package.nix b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
index 426b4e93cf37..4913ecb3ed43 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
@@ -1,13 +1,9 @@
 {
   buildFHSEnv,
-  callPackage,
+  shticker-book-unwritten-unwrapped,
   lib,
 }:
-let
 
-  shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
-
-in
 buildFHSEnv {
   pname = "shticker_book_unwritten";
   inherit (shticker-book-unwritten-unwrapped) version;
diff --git a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix b/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
deleted file mode 100644
index 856dcacee0d3..000000000000
--- a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  rustPlatform,
-  fetchCrate,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "shticker-book-unwritten";
-  version = "1.2.0";
-
-  src = fetchCrate {
-    inherit version;
-    crateName = "shticker_book_unwritten";
-    hash = "sha256-jI2uL8tMUmjZ5jPkCV2jb98qtKwi9Ti4NVCPfuO3iB4=";
-  };
-
-  cargoHash = "sha256-0eumZoAL8/nkeFS+sReCAYKHiXiqZHfdC/9Ao5U6/SQ=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-}
