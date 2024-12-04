From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ripasso-cursive: cosmetic changes
Date: Wed, 04 Dec 2024 12:04:12 +0000
Message-ID: <361736.patch.32d974860262@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736/commits/32d9748602625aa7595a460905dd2258b6843c2f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 34 ++++++++++++---------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index 73627babc845..fa75bd01726f 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -2,14 +2,18 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  gpgme,
+  installShellFiles,
   pkg-config,
   python3,
-  openssl,
+
+  # buildInputs
   libgpg-error,
-  gpgme,
-  xorg,
   nettle,
-  installShellFiles,
+  openssl,
+  xorg,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "cortex";
     repo = "ripasso";
-    rev = "release-${version}";
+    rev = "refs/tags/release-${version}";
     hash = "sha256-j98X/+UTea4lCtFfMpClnfcKlvxm4DpOujLc0xc3VUY=";
   };
 
@@ -32,35 +36,35 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [ "-p ripasso-cursive" ];
 
   nativeBuildInputs = [
-    pkg-config
     gpgme
-    python3
     installShellFiles
+    pkg-config
+    python3
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    openssl
-    libgpg-error
     gpgme
-    xorg.libxcb
+    libgpg-error
     nettle
+    openssl
+    xorg.libxcb
   ];
 
   preCheck = ''
-    export HOME=$TMPDIR
+    export HOME=$(mktemp -d)
   '';
 
   postInstall = ''
     installManPage target/man-page/cursive/ripasso-cursive.1
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple password manager written in Rust";
     mainProgram = "ripasso-cursive";
     homepage = "https://github.com/cortex/ripasso";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ sgo ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ sgo ];
+    platforms = lib.platforms.unix;
   };
 }
