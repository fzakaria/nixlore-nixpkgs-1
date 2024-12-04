From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-tui: 0.8.2 -> 0.9.1
Date: Wed, 04 Dec 2024 19:03:09 +0000
Message-ID: <361843.patch.194c000ab52a@nixpkgs.nixlore.dev>
In-Reply-To: <361843@nixpkgs.nixlore.dev>
References: <361843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361843/commits/194c000ab52a424c7a6b73b01ee99b7b6ef79735
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/wiki-tui/default.nix |  10 +-
 pkgs/misc/wiki-tui/time.patch  | 211 ---------------------------------
 2 files changed, 3 insertions(+), 218 deletions(-)
 delete mode 100644 pkgs/misc/wiki-tui/time.patch

diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
index 4d96c78cb560..4234894fcfd8 100644
--- a/pkgs/misc/wiki-tui/default.nix
+++ b/pkgs/misc/wiki-tui/default.nix
@@ -11,19 +11,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wiki-tui";
-  version = "0.8.2";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "Builditluc";
     repo = "wiki-tui";
     rev = "v${version}";
-    hash = "sha256-euyg4wYWYerYT3hKdOCjokx8lJldGN7E3PHimDgQy3U=";
+    hash = "sha256-eTDxRrTP9vX7F1lmDCuF6g1pfaZChqB8Pv1kfrd7I9w=";
   };
 
-  # Note: bump `time` dependency to be able to build with rust 1.80, should be removed on the next
-  # release (see: https://github.com/NixOS/nixpkgs/issues/332957)
-  cargoPatches = [ ./time.patch ];
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -31,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
-  cargoHash = "sha256-XovbT+KC0va7yC5j7kf6t1SnXe1uyy1KI8FRV1AwkS0=";
+  cargoHash = "sha256-fLA7dF91mEgjTnbhujTKaHX+qmpzYaqzL8cc/x+mrUk=";
 
   meta = with lib; {
     description = "Simple and easy to use Wikipedia Text User Interface";
diff --git a/pkgs/misc/wiki-tui/time.patch b/pkgs/misc/wiki-tui/time.patch
deleted file mode 100644
index 09cd2a41d36e..000000000000
--- a/pkgs/misc/wiki-tui/time.patch
+++ /dev/null
@@ -1,211 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index e66f0ac..918c3b2 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -318,7 +318,7 @@ dependencies = [
-  "log",
-  "num",
-  "owning_ref",
-- "time 0.3.22",
-+ "time 0.3.36",
-  "unicode-segmentation",
-  "unicode-width",
-  "xi-unicode",
-@@ -344,7 +344,7 @@ dependencies = [
-  "ident_case",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -355,7 +355,16 @@ checksum = "29a358ff9f12ec09c3e61fef9b5a9902623a695a46a917b07f269bff1445611a"
- dependencies = [
-  "darling_core",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
-+]
-+
-+[[package]]
-+name = "deranged"
-+version = "0.3.11"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b42b6fa04a440b495c8b04d0e71b707c585f83cb9cb28cf8cd0d976c315e31b4"
-+dependencies = [
-+ "powerfmt",
- ]
- 
- [[package]]
-@@ -427,7 +436,7 @@ checksum = "8560b409800a72d2d7860f8e5f4e0b0bd22bea6a352ea2a9ce30ccdef7f16d2f"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -448,7 +457,7 @@ dependencies = [
-  "darling",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -1025,6 +1034,12 @@ dependencies = [
-  "num-traits",
- ]
- 
-+[[package]]
-+name = "num-conv"
-+version = "0.1.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
-+
- [[package]]
- name = "num-integer"
- version = "0.1.45"
-@@ -1129,7 +1144,7 @@ checksum = "a948666b637a0f465e8564c73e89d4dde00d72d4d473cc972f390fc3dcee7d9c"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -1282,6 +1297,12 @@ version = "0.3.27"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "26072860ba924cbfa98ea39c8c19b4dd6a4a25423dbdf219c1eca91aa0cf6964"
- 
-+[[package]]
-+name = "powerfmt"
-+version = "0.2.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "439ee305def115ba05938db6eb1644ff94165c5ab5e9420d1c1bcedbba909391"
-+
- [[package]]
- name = "ppv-lite86"
- version = "0.2.17"
-@@ -1518,9 +1539,9 @@ dependencies = [
- 
- [[package]]
- name = "serde"
--version = "1.0.167"
-+version = "1.0.193"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7daf513456463b42aa1d94cff7e0c24d682b429f020b9afa4f5ba5c40a22b237"
-+checksum = "25dd9975e68d0cb5aa1120c288333fc98731bd1dd12f561e468ea4728c042b89"
- dependencies = [
-  "serde_derive",
- ]
-@@ -1537,13 +1558,13 @@ dependencies = [
- 
- [[package]]
- name = "serde_derive"
--version = "1.0.167"
-+version = "1.0.193"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b69b106b68bc8054f0e974e70d19984040f8a5cf9215ca82626ea4853f82c4b9"
-+checksum = "43576ca501357b9b071ac53cdc7da8ef0cbd9493d8df094cd821777ea6e894d3"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -1565,7 +1586,7 @@ checksum = "1d89a8107374290037607734c0b73a85db7ed80cae314b3c5791f192a496e731"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -1750,9 +1771,9 @@ dependencies = [
- 
- [[package]]
- name = "syn"
--version = "2.0.23"
-+version = "2.0.32"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "59fb7d6d8281a51045d62b8eb3a7d1ce347b76f312af50cd3dc0af39c87c1737"
-+checksum = "239814284fd6f1a4ffe4ca893952cdd93c224b6a1571c9a9eadd670295c0c9e2"
- dependencies = [
-  "proc-macro2",
-  "quote",
-@@ -1832,7 +1853,7 @@ checksum = "463fe12d7993d3b327787537ce8dd4dfa058de32fc2b195ef3cde03dc4771e8f"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
- ]
- 
- [[package]]
-@@ -1859,13 +1880,16 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.22"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ea9e1b3cf1243ae005d9e74085d4d542f3125458f3a81af210d901dcd7411efd"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-+ "deranged",
-  "itoa",
-  "libc",
-+ "num-conv",
-  "num_threads",
-+ "powerfmt",
-  "serde",
-  "time-core",
-  "time-macros",
-@@ -1873,16 +1897,17 @@ dependencies = [
- 
- [[package]]
- name = "time-core"
--version = "0.1.1"
-+version = "0.1.2"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7300fbefb4dadc1af235a9cef3737cea692a9d97e1b9cbcd4ebdae6f8868e6fb"
-+checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.9"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "372950940a5f07bf38dbe211d7283c9e6d7327df53794992d293e534c733d09b"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-+ "num-conv",
-  "time-core",
- ]
- 
-@@ -2133,7 +2158,7 @@ dependencies = [
-  "once_cell",
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
-  "wasm-bindgen-shared",
- ]
- 
-@@ -2167,7 +2192,7 @@ checksum = "54681b18a46765f095758388f2d0cf16eb8d4169b639ab575a8f5693af210c7b"
- dependencies = [
-  "proc-macro2",
-  "quote",
-- "syn 2.0.23",
-+ "syn 2.0.32",
-  "wasm-bindgen-backend",
-  "wasm-bindgen-shared",
- ]
