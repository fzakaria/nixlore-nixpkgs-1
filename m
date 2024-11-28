From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] cargo-c: migrate to pkgs/by-name
Date: Thu, 28 Nov 2024 06:01:40 +0000
Message-ID: <359737.patch.d67b04ba27b9@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/d67b04ba27b9bb7d5737301e9750e7b33d6bc977
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-c/package.nix           | 64 +++++++++++++++++++
 .../tools/rust/cargo-c/default.nix            | 64 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 64 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-c/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-c/default.nix

diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
new file mode 100644
index 000000000000..2e25e80fdd50
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  curl,
+  openssl,
+  stdenv,
+  rav1e,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-c";
+  version = "0.10.2";
+
+  src = fetchCrate {
+    inherit pname;
+    # this version may need to be updated along with package version
+    version = "${version}+cargo-0.80.0";
+    hash = "sha256-ltxd4n3oo8ZF/G/zmR4FSVtNOkxwCjDv6PdxkmWxZ+8=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-tCJ7Giyj7Wqowhk0N7CkvAiWvF6DBNw7G7aAnn2+mp8=";
+
+  nativeBuildInputs = [
+    pkg-config
+    (lib.getDev curl)
+  ];
+  buildInputs = [
+    openssl
+    curl
+  ];
+
+  # Ensure that we are avoiding build of the curl vendored in curl-sys
+  doInstallCheck = stdenv.hostPlatform.libc == "glibc";
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    ldd "$out/bin/cargo-cbuild" | grep libcurl.so
+
+    runHook postInstallCheck
+  '';
+
+  passthru.tests = {
+    inherit rav1e;
+  };
+
+  meta = with lib; {
+    description = "Cargo subcommand to build and install C-ABI compatible dynamic and static libraries";
+    longDescription = ''
+      Cargo C-ABI helpers. A cargo applet that produces and installs a correct
+      pkg-config file, a static library and a dynamic library, and a C header
+      to be used by any C (and C-compatible) software.
+    '';
+    homepage = "https://github.com/lu-zero/cargo-c";
+    changelog = "https://github.com/lu-zero/cargo-c/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      cpu
+      matthiasbeyer
+    ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
deleted file mode 100644
index 2e25e80fdd50..000000000000
--- a/pkgs/development/tools/rust/cargo-c/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-  pkg-config,
-  curl,
-  openssl,
-  stdenv,
-  rav1e,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-c";
-  version = "0.10.2";
-
-  src = fetchCrate {
-    inherit pname;
-    # this version may need to be updated along with package version
-    version = "${version}+cargo-0.80.0";
-    hash = "sha256-ltxd4n3oo8ZF/G/zmR4FSVtNOkxwCjDv6PdxkmWxZ+8=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-tCJ7Giyj7Wqowhk0N7CkvAiWvF6DBNw7G7aAnn2+mp8=";
-
-  nativeBuildInputs = [
-    pkg-config
-    (lib.getDev curl)
-  ];
-  buildInputs = [
-    openssl
-    curl
-  ];
-
-  # Ensure that we are avoiding build of the curl vendored in curl-sys
-  doInstallCheck = stdenv.hostPlatform.libc == "glibc";
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    ldd "$out/bin/cargo-cbuild" | grep libcurl.so
-
-    runHook postInstallCheck
-  '';
-
-  passthru.tests = {
-    inherit rav1e;
-  };
-
-  meta = with lib; {
-    description = "Cargo subcommand to build and install C-ABI compatible dynamic and static libraries";
-    longDescription = ''
-      Cargo C-ABI helpers. A cargo applet that produces and installs a correct
-      pkg-config file, a static library and a dynamic library, and a C header
-      to be used by any C (and C-compatible) software.
-    '';
-    homepage = "https://github.com/lu-zero/cargo-c";
-    changelog = "https://github.com/lu-zero/cargo-c/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      cpu
-      matthiasbeyer
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5c107595d25..bc9810833ab2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6562,7 +6562,6 @@ with pkgs;
 
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
-  cargo-c = callPackage ../development/tools/rust/cargo-c { };
   cargo-clone = callPackage ../development/tools/rust/cargo-clone {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
