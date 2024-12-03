From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tplay: remove unused libclang from build closure
Date: Tue, 03 Dec 2024 02:23:51 +0000
Message-ID: <361298.patch.173c0f319447@nixpkgs.nixlore.dev>
In-Reply-To: <361298@nixpkgs.nixlore.dev>
References: <361298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361298/commits/173c0f319447041408f8a826c22032f56d227571
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tplay/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
index 1de2fe2e4daf..e3ef32f48869 100644
--- a/pkgs/by-name/tp/tplay/package.nix
+++ b/pkgs/by-name/tp/tplay/package.nix
@@ -7,7 +7,6 @@
   ffmpeg,
   openssl,
   alsa-lib,
-  libclang,
   opencv,
   makeWrapper,
 }:
@@ -42,7 +41,6 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl.dev
     alsa-lib.dev
-    (lib.getLib libclang)
     ffmpeg.dev
     opencv
   ];
