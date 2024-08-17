From: "Matthew Dargan" <matthewdargan57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rain-bittorrent: set version to 1.13.0
Date: Sat, 17 Aug 2024 20:31:56 +0000
Message-ID: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
In-Reply-To: <335455@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455/commits/28b62e18cd634b2c5b875e0f0c0a294264b61a5a
X-GitHub-Login: justinrubek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 469fe096db0f..977f38399642 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -4,24 +4,27 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule rec {
   pname = "rain";
-  version = "1.30.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
-    rev = "v1.13.0";
-    sha256 = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";
   };
 
   vendorHash = "sha256-40DK0D9TRJDfrMbBJNpcNzvjKb/uXN/Yz5Bb7oXBh+E=";
 
-  meta = with lib; {
+  meta = {
     description = "BitTorrent client and library in Go";
     homepage = "https://github.com/cenkalti/rain";
-    license = licenses.mit;
-    maintainers = with maintainers; [ justinrubek ];
+    license = lib.licenses.mit;
     mainProgram = "rain";
+    maintainers = with lib.maintainers; [
+      justinrubek
+      matthewdargan
+    ];
   };
 }
