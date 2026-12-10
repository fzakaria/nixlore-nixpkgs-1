From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] libetebase: update openssl-sys for openssl 4
Date: Thu, 10 Dec 2026 21:06:10 +0000
Message-ID: <600497.patch.5335c142746a@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/5335c142746a22003a41f451b4a3aad582e01abb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210610.8iciYJAcQW873oAOdDc1u-mpixzWaRyWfa5xoEEvVHY@z>

---
 pkgs/by-name/li/libetebase/package.nix        |  5 ++-
 .../li/libetebase/update-openssl-sys.patch    | 34 +++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libetebase/update-openssl-sys.patch

diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 8ac432988762..ebcbbeec110a 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -20,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-B+MfnYbxIbgMHFWWOYhap1MEbV3/NNYuR9goJDTNn9A=";
   };
 
-  cargoHash = "sha256-ZLQFERi38+0SUxWaYAL4AepgVuAQKo9pxjcMkzA55BM=";
+  # update to a newer openssl-sys for openssl 4 compatibility
+  cargoPatches = [ ./update-openssl-sys.patch ];
+
+  cargoHash = "sha256-jut/e+ozd6Je01w31qkcoIslRlDVy+jYQ/zqVvEgeDw=";
 
   env.SODIUM_USE_PKG_CONFIG = true;
 
diff --git a/pkgs/by-name/li/libetebase/update-openssl-sys.patch b/pkgs/by-name/li/libetebase/update-openssl-sys.patch
new file mode 100644
index 000000000000..bf251ef7afdf
--- /dev/null
+++ b/pkgs/by-name/li/libetebase/update-openssl-sys.patch
@@ -0,0 +1,34 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index ae5370c3cf..fdcca31a69 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -797,15 +797,14 @@ checksum = "945462a4b81e43c4e3ba96bd7b49d834c6f61198356aa858733bc4acf3cbe62e"
+ 
+ [[package]]
+ name = "openssl"
+-version = "0.10.72"
++version = "0.10.82"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "fedfea7d58a1f73118430a55da6a286e7b044961736ce96a16a17068ea25e5da"
++checksum = "4de8111e94a56adca7ebfe6c365b6d42f99deb69b74b6becacd4204e2f193aa2"
+ dependencies = [
+  "bitflags 2.8.0",
+  "cfg-if",
+  "foreign-types",
+  "libc",
+- "once_cell",
+  "openssl-macros",
+  "openssl-sys",
+ ]
+@@ -829,9 +828,9 @@ checksum = "d05e27ee213611ffe7d6348b942e8f942b37114c00cc03cec254295a4a17852e"
+ 
+ [[package]]
+ name = "openssl-sys"
+-version = "0.9.108"
++version = "0.9.118"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "e145e1651e858e820e4860f7b9c5e169bc1d8ce1c86043be79fa7b7634821847"
++checksum = "19c413d6ec9ebaf5e1c829d355cb3e9f783778d700f135be0921d52fce3c60ae"
+ dependencies = [
+  "cc",
+  "libc",
