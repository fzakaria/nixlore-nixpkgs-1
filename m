From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] birdwatcher: avoid 'with lib' usage
Date: Sun, 20 Oct 2024 14:48:51 +0000
Message-ID: <350032.patch.fe4ca0386582@nixpkgs.nixlore.dev>
In-Reply-To: <350032@nixpkgs.nixlore.dev>
References: <350032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350032/commits/fe4ca0386582e3bdb5762ef28108c1d29bc9f699
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/birdwatcher/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/birdwatcher/default.nix b/pkgs/servers/birdwatcher/default.nix
index b15c49686239..3afde5683c3a 100644
--- a/pkgs/servers/birdwatcher/default.nix
+++ b/pkgs/servers/birdwatcher/default.nix
@@ -24,12 +24,12 @@ buildGoModule rec {
     inherit (nixosTests) birdwatcher;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/alice-lg/birdwatcher";
     description = "Small HTTP server meant to provide an API defined by Barry O'Donovan's birds-eye to the BIRD internet routing daemon";
     changelog = "https://github.com/alice-lg/birdwatcher/blob/master/CHANGELOG";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ stv0g ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stv0g ];
     mainProgram = "birdwatcher";
   };
 }
