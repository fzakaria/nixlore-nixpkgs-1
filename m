From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] bottom: enable tests
Date: Sat, 30 Nov 2024 21:56:27 +0000
Message-ID: <360568.patch.56eb633cc2a9@nixpkgs.nixlore.dev>
In-Reply-To: <360568@nixpkgs.nixlore.dev>
References: <360568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360568/commits/56eb633cc2a9be91b71c3e9da7d41a1ca101133d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index 583cc57e37ee..a91bdf353682 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -33,8 +33,6 @@ rustPlatform.buildRustPackage rec {
     apple-sdk_11
   ];
 
-  doCheck = false;
-
   postInstall = ''
     installManPage target/tmp/bottom/manpage/btm.1
     installShellCompletion \
@@ -44,6 +42,10 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 desktop/bottom.desktop -t $out/share/applications
   '';
 
+  preCheck = ''
+    HOME=$(mktemp -d)
+  '';
+
   BTM_GENERATE = true;
 
   passthru = {
