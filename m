From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zellij: 0.41.1 -> 0.41.2
Date: Tue, 19 Nov 2024 13:11:25 +0000
Message-ID: <357261.patch.d33fc745e4c6@nixpkgs.nixlore.dev>
In-Reply-To: <357261@nixpkgs.nixlore.dev>
References: <357261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357261/commits/d33fc745e4c60197d3c3f672164e51f8f2afa0da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zellij-org/zellij/compare/v0.41.1...v0.41.2

Changelog: https://github.com/zellij-org/zellij/blob/v0.41.2/CHANGELOG.md
---
 pkgs/by-name/ze/zellij/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
index 5d7b348bc1f8..c11f44d4f255 100644
--- a/pkgs/by-name/ze/zellij/package.nix
+++ b/pkgs/by-name/ze/zellij/package.nix
@@ -14,25 +14,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zellij";
-  version = "0.41.1";
+  version = "0.41.2";
 
   src = fetchFromGitHub {
     owner = "zellij-org";
     repo = "zellij";
-    rev = "v${version}";
-    hash = "sha256-EUoJHM0Jm0uFKFeHhtzon/ZRC615SHfYa1gr4RnCNBw=";
+    hash = "sha256-xdWfaXWmqFJuquE7n3moUjGuFqKB90OE6lqPuC3onOg=";
   };
 
-  cargoHash = "sha256-rI3pa0dvC/OVJz8gzD1bM0Q+8OWwvGj+jGDEMSbSb2I=";
-
-  env.OPENSSL_NO_VENDOR = 1;
-
-  # Workaround for https://github.com/zellij-org/zellij/issues/3720
+  # Remove the `vendored_curl` feature in order to link against the libcurl from nixpkgs instead of
+  # the vendored one
   postPatch = ''
-    substituteInPlace zellij-utils/Cargo.toml \
-      --replace-fail 'isahc = "1.7.2"' 'isahc = { version = "1.7.2", default-features = false, features = ["http2", "text-decoding"] }'
+    substituteInPlace Cargo.toml \
+      --replace-fail ', "vendored_curl"' ""
   '';
 
+  cargoHash = "sha256-38hTOsa1a5vpR1i8GK1aq1b8qaJoCE74ewbUOnun+Qs=";
+
+  env.OPENSSL_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     mandown
     installShellFiles
@@ -63,7 +63,6 @@ rustPlatform.buildRustPackage rec {
     ''
       mandown docs/MANPAGE.md > zellij.1
       installManPage zellij.1
-
     ''
     + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd $pname \
