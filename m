From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] armagetronad: add passthru.tests
Date: Mon, 03 Jun 2024 06:59:29 +0000
Message-ID: <316823.patch.105bb49c4ba2@nixpkgs.nixlore.dev>
In-Reply-To: <316823@nixpkgs.nixlore.dev>
References: <316823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316823/commits/105bb49c4ba26b5d806e842415b2f2279f8a31ad
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/armagetronad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index 2b954cfa6689..8f0203c1a360 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -23,6 +23,7 @@
 , protobuf
 , xvfb-run
 , gnugrep
+, nixosTests
 , dedicatedServer ? false
 }:
 
@@ -191,6 +192,7 @@ let
           {
             # Allow both a "dedicated" passthru and a passthru for all the options other than the latest version, which this is.
             dedicated = mkArmagetron fn true;
+            tests.armagetronad = nixosTests.armagetronad;
           };
 
       meta = with lib; {
