From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] jujutsu: format with `nixfmt-rfc-style`
Date: Thu, 05 Sep 2024 03:25:03 +0000
Message-ID: <339702.patch.4ed8e990818e@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/4ed8e990818e900c8b896881616ef97dedcd3667
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/jujutsu/default.nix    | 71 +++++++++++--------
 1 file changed, 40 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
index 1736287f2efd..7b6eaad444d5 100644
--- a/pkgs/applications/version-management/jujutsu/default.nix
+++ b/pkgs/applications/version-management/jujutsu/default.nix
@@ -1,21 +1,22 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchpatch2
-, rustPlatform
-, Security
-, SystemConfiguration
-, pkg-config
-, libiconv
-, openssl
-, gzip
-, libssh2
-, libgit2
-, zstd
-, installShellFiles
-, nix-update-script
-, testers
-, jujutsu
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  rustPlatform,
+  Security,
+  SystemConfiguration,
+  pkg-config,
+  libiconv,
+  openssl,
+  gzip,
+  libssh2,
+  libgit2,
+  zstd,
+  installShellFiles,
+  nix-update-script,
+  testers,
+  jujutsu,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,9 +32,12 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-BOO1jP1Y5CNbE97zj+tpariiBdcuxKb1wyvI7i/VpYI=";
 
-  cargoBuildFlags = [ "--bin" "jj" ]; # don't install the fake editors
+  cargoBuildFlags = [
+    "--bin"
+    "jj"
+  ]; # don't install the fake editors
   useNextest = false; # nextest is the upstream integration framework, but is problematic for test skipping
-  ZSTD_SYS_USE_PKG_CONFIG = "1";    # disable vendored zlib
+  ZSTD_SYS_USE_PKG_CONFIG = "1"; # disable vendored zlib
   LIBGIT2_NO_VENDOR = "1"; # disable vendored libgit2
   LIBSSH2_SYS_USE_PKG_CONFIG = "1"; # disable vendored libssh2
 
@@ -43,16 +47,18 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-    zstd
-    libgit2
-    libssh2
-  ] ++ lib.optionals stdenv.isDarwin [
-    Security
-    SystemConfiguration
-    libiconv
-  ];
+  buildInputs =
+    [
+      openssl
+      zstd
+      libgit2
+      libssh2
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      Security
+      SystemConfiguration
+      libiconv
+    ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     $out/bin/jj util mangen > ./jj.1
@@ -84,7 +90,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/martinvonz/jj";
     changelog = "https://github.com/martinvonz/jj/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ _0x4A6F thoughtpolice ];
+    maintainers = with maintainers; [
+      _0x4A6F
+      thoughtpolice
+    ];
     mainProgram = "jj";
   };
 }
