From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] is-fast: 0.8.5 -> 0.16.2
Date: Fri, 02 May 2025 17:36:24 +0000
Message-ID: <403691.patch.765f400d3039@nixpkgs.nixlore.dev>
In-Reply-To: <403691@nixpkgs.nixlore.dev>
References: <403691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403691/commits/765f400d3039ed78362b76d29487341554de1e72
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/is-fast/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
index 47e93a82797d..c1cad113e46c 100644
--- a/pkgs/by-name/is/is-fast/package.nix
+++ b/pkgs/by-name/is/is-fast/package.nix
@@ -4,39 +4,36 @@
   fetchFromGitHub,
   stdenv,
   pkg-config,
-  openssl,
   oniguruma,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "is-fast";
-  version = "0.8.5";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "Magic-JD";
     repo = "is-fast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6gMXYOgPlVaN5UM+U55Jtbva8/i9BFghBaqboqTwdPg=";
+    hash = "sha256-Wzpd8yA3IpCN3sye1Fk3CUkCihEP6trqPI+oskULS7c=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-EQdO4K3AQL0BR9hnoViiCMhDbcg2db8Ho2Ilvysr1dU=";
+  cargoHash = "sha256-+v1cxH1NKF1tjyc7Bqpd77q6Le8CqvtQ5p0H2ICqc1I=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    openssl
-    oniguruma
-  ];
+  buildInputs = [ oniguruma ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Error creating config directory: Operation not permitted (os error 1)
     # Using writableTmpDirAsHomeHomeHook is not working
