From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-cbindgen: Fix cbindgen with a cargo and rustc wrapper
Date: Fri, 20 Jun 2025 15:39:56 +0000
Message-ID: <418465.patch.456146cade50@nixpkgs.nixlore.dev>
In-Reply-To: <418465@nixpkgs.nixlore.dev>
References: <418465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418465/commits/456146cade505ae36a2f7ad28c586c65e66dd975
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-cbindgen/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/ru/rust-cbindgen/package.nix b/pkgs/by-name/ru/rust-cbindgen/package.nix
index 2ec1bc30eb2d..5bbb6313ec06 100644
--- a/pkgs/by-name/ru/rust-cbindgen/package.nix
+++ b/pkgs/by-name/ru/rust-cbindgen/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   rustPlatform,
   python3Packages,
+  makeBinaryWrapper,
   nix-update-script,
   cmake,
+  cargo,
+  rustc,
 
   # tests
   firefox-unwrapped,
@@ -27,6 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-BErgOnmatxpfF5Ip44WOqnEWOzOJaVP6vfhXPsF9wuc=";
 
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
   nativeCheckInputs = [
     cmake
     python3Packages.cython
@@ -48,6 +55,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "--skip test_body"
     ];
 
+  postInstall = ''
+    wrapProgram "$out/bin/cbindgen" \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          cargo
+          rustc
+        ]
+      }
+  '';
+
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
