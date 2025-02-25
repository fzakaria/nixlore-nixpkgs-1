From: "Peter Frank" <mdm23@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealist 3.1.9 -> 3.2.4
Date: Tue, 25 Feb 2025 10:58:22 +0000
Message-ID: <384983.patch.b191a4cda75c@nixpkgs.nixlore.dev>
In-Reply-To: <384983@nixpkgs.nixlore.dev>
References: <384983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384983/commits/b191a4cda75ccca56059b45e7eb94cac8b5f1a01
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surrealist/0001-Cargo.patch | 148 --------------------
 pkgs/by-name/su/surrealist/package.nix      |  21 +--
 2 files changed, 5 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/by-name/su/surrealist/0001-Cargo.patch

diff --git a/pkgs/by-name/su/surrealist/0001-Cargo.patch b/pkgs/by-name/su/surrealist/0001-Cargo.patch
deleted file mode 100644
index 9b175cc9a50e..000000000000
--- a/pkgs/by-name/su/surrealist/0001-Cargo.patch
+++ /dev/null
@@ -1,148 +0,0 @@
-diff --git a/src-tauri/Cargo.lock b/src-tauri/Cargo.lock
-index 55f480a8..a69f9ed9 100644
---- a/src-tauri/Cargo.lock
-+++ b/src-tauri/Cargo.lock
-@@ -1839,6 +1839,22 @@ dependencies = [
-  "tower-service",
- ]
- 
-+[[package]]
-+name = "hyper-tls"
-+version = "0.6.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "70206fc6890eaca9fde8a0bf71caa2ddfc9fe045ac9e5c70df101a7dbde866e0"
-+dependencies = [
-+ "bytes",
-+ "http-body-util",
-+ "hyper",
-+ "hyper-util",
-+ "native-tls",
-+ "tokio",
-+ "tokio-native-tls",
-+ "tower-service",
-+]
-+
- [[package]]
- name = "hyper-util"
- version = "0.1.3"
-@@ -2302,6 +2318,23 @@ dependencies = [
-  "windows-sys 0.52.0",
- ]
- 
-+[[package]]
-+name = "native-tls"
-+version = "0.2.12"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "a8614eb2c83d59d1c8cc974dd3f920198647674a0a035e1af1fa58707e317466"
-+dependencies = [
-+ "libc",
-+ "log",
-+ "openssl",
-+ "openssl-probe",
-+ "openssl-sys",
-+ "schannel",
-+ "security-framework",
-+ "security-framework-sys",
-+ "tempfile",
-+]
-+
- [[package]]
- name = "ndk"
- version = "0.7.0"
-@@ -2511,6 +2544,12 @@ dependencies = [
-  "syn 2.0.50",
- ]
- 
-+[[package]]
-+name = "openssl-probe"
-+version = "0.1.5"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ff011a302c396a5197692431fc1948019154afc178baf7d8e37367442a4601cf"
-+
- [[package]]
- name = "openssl-src"
- version = "300.2.3+3.2.1"
-@@ -3416,6 +3455,15 @@ dependencies = [
-  "winapi-util",
- ]
- 
-+[[package]]
-+name = "schannel"
-+version = "0.1.23"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "fbc91545643bcf3a0bbb6569265615222618bdf33ce4ffbbd13c4bbd4c093534"
-+dependencies = [
-+ "windows-sys 0.52.0",
-+]
-+
- [[package]]
- name = "schemars"
- version = "0.8.19"
-@@ -3460,6 +3508,29 @@ version = "4.1.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "1c107b6f4780854c8b126e228ea8869f4d7b71260f962fefb57b996b8959ba6b"
- 
-+[[package]]
-+name = "security-framework"
-+version = "2.10.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "770452e37cad93e0a50d5abc3990d2bc351c36d0328f86cefec2f2fb206eaef6"
-+dependencies = [
-+ "bitflags 1.3.2",
-+ "core-foundation",
-+ "core-foundation-sys",
-+ "libc",
-+ "security-framework-sys",
-+]
-+
-+[[package]]
-+name = "security-framework-sys"
-+version = "2.11.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "75da29fe9b9b08fe9d6b22b5b4bcbc75d8db3aa31e639aa56bb62e9d46bfceaf"
-+dependencies = [
-+ "core-foundation-sys",
-+ "libc",
-+]
-+
- [[package]]
- name = "selectors"
- version = "0.22.0"
-@@ -3847,6 +3918,7 @@ name = "surrealist"
- version = "0.0.0"
- dependencies = [
-  "dirs",
-+ "hyper-tls",
-  "log",
-  "openssl",
-  "portpicker",
-@@ -4563,6 +4635,16 @@ dependencies = [
-  "windows-sys 0.48.0",
- ]
- 
-+[[package]]
-+name = "tokio-native-tls"
-+version = "0.3.1"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "bbae76ab933c85776efabc971569dd6119c580d8f5d448769dec1764bf796ef2"
-+dependencies = [
-+ "native-tls",
-+ "tokio",
-+]
-+
- [[package]]
- name = "tokio-rustls"
- version = "0.25.0"
-diff --git a/src-tauri/Cargo.toml b/src-tauri/Cargo.toml
-index 3e3ab7ee..b6612f95 100644
---- a/src-tauri/Cargo.toml
-+++ b/src-tauri/Cargo.toml
-@@ -28,6 +28,8 @@ time = { version = "0.3", default-features = false}
- log = "^0.4"
- url = "2"
- 
-+hyper-tls = "0.6.0"
-+
- [target.'cfg(target_os = "linux")'.dependencies]
- openssl = { version = "0.10.64", features = ["vendored"] }
- 
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index 99bf40004f78..175366a2c8fe 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -50,35 +50,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "surrealist";
-  version = "3.1.9";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealist";
     rev = "surrealist-v${finalAttrs.version}";
-    hash = "sha256-p+Tyu65A+vykqafu1RCRKYFXb435Uyu9WxUoEqjI8d8=";
+    hash = "sha256-FWNGC0QoEUu1h3e3sfgWmbvqcNNvfWXU7PEjTXxu9Qo=";
   };
 
-  # HACK: A dependency (surrealist -> tauri -> **reqwest**) contains hyper-tls
-  # as an actually optional dependency. It ends up in the `Cargo.lock` file of
-  # tauri, but not in the one of surrealist. We apply a patch to `Cargo.toml`
-  # and `Cargo.lock` to ensure that we have it in our vendor archive. This may
-  # be a result of the following bug:
-  # https://github.com/rust-lang/cargo/issues/10801
-  patches = [
-    ./0001-Cargo.patch
-  ];
-
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) patches src;
+    inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";
-    hash = "sha256-qrPIcWpdrvTmaFcfKAfz+n8a6lp6IcIMq9ZCHaa7AHQ=";
-    patchFlags = [ "-p2" ];
+    hash = "sha256-Su9ZOPIskV5poeS8pgtri+sZANBpdgnuCsQqE4WKFdA=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JwOY6Z8UjbrodSQ3csnT+puftbQUDF3NIK7o6rSpl2o=";
+    hash = "sha256-oreeV9g16/F7JGLApi0Uq+vTqNhIg7Lg1Z4k00RUOYI=";
   };
 
   nativeBuildInputs = [
