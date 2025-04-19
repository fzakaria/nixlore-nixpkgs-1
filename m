From: "krovuxdev" <62192487+krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ouch: 0.5.1 -> 0.6.1
Date: Sat, 19 Apr 2025 03:28:29 +0000
Message-ID: <399938.patch.6f5a8cefa81f@nixpkgs.nixlore.dev>
In-Reply-To: <399938@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938/commits/6f5a8cefa81f6953ec4f75d51773a4f73d6c8638
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 86267edd9f50..8cfa783c001d 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -5,32 +5,40 @@
   installShellFiles,
   pkg-config,
   bzip2,
+  bzip3,
   xz,
+  git,
   zlib,
   zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ouch";
-  version = "0.5.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "ouch-org";
     repo = "ouch";
     rev = version;
-    hash = "sha256-WO1fetu39fcLGcrbzFh+toHpnyxWuDVHtmjuH203hzQ=";
+    hash = "sha256-vNeOJOyQsjDUzScA1a/W+SI1Z67HTLiHjwWZZpr1Paw=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-LBigtb8kYAgPb4X+L0a/mzPLPEUk5aEHigZuI4Y8N+k=";
+  cargoHash = "sha256-mMoYJ3dLpb1Y3Ocdyxg1brE7xYeZBbtUg0J/2HTK0hE=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  nativeCheckInputs = [
+    git
   ];
 
   buildInputs = [
     bzip2
+    bzip3
     xz
     zlib
     zstd
@@ -38,11 +46,6 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = [ "zstd/pkg-config" ];
 
-  preCheck = ''
-    substituteInPlace tests/ui.rs \
-      --replace 'format!(r"/private{path}")' 'path.to_string()'
-  '';
-
   postInstall = ''
     installManPage artifacts/*.1
     installShellCompletion artifacts/ouch.{bash,fish} --zsh artifacts/_ouch
