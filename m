From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: unvendor rust-openssl
Date: Sat, 26 Oct 2024 19:21:09 +0000
Message-ID: <351510.patch.3fe002b0d247@nixpkgs.nixlore.dev>
In-Reply-To: <351510@nixpkgs.nixlore.dev>
References: <351510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351510/commits/3fe002b0d2471d7d87566329974435bdc782e0fb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zellij/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
index e069d0c8d87f..2097787f4855 100644
--- a/pkgs/tools/misc/zellij/default.nix
+++ b/pkgs/tools/misc/zellij/default.nix
@@ -3,7 +3,6 @@
 , rustPlatform
 , stdenv
 , installShellFiles
-, perl
 , pkg-config
 , libiconv
 , openssl
@@ -30,10 +29,11 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     mandown
     installShellFiles
-    perl
     pkg-config
   ];
 
+  OPENSSL_NO_VENDOR = 1;
+
   buildInputs = [
     openssl
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
