From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] armagetronad: add passthru.tests
Date: Wed, 31 Jul 2024 09:28:45 +0000
Message-ID: <331239.patch.59f46c85e437@nixpkgs.nixlore.dev>
In-Reply-To: <331239@nixpkgs.nixlore.dev>
References: <331239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331239/commits/59f46c85e4373bb44509537bcad1743f46eebd20
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84d6bb650796c9bc3ad776aa62535487f957f43f)
---
 pkgs/games/armagetronad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index 4e72d2d746a0..8541a0ad1936 100644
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
