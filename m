From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imposm: 0.14.0 -> 0.14.1
Date: Mon, 24 Feb 2025 14:09:10 +0000
Message-ID: <384778.patch.01e64848fb86@nixpkgs.nixlore.dev>
In-Reply-To: <384778@nixpkgs.nixlore.dev>
References: <384778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384778/commits/01e64848fb863f92f8be1b71a0a976b8f6c46245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imposm/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/im/imposm/package.nix b/pkgs/by-name/im/imposm/package.nix
index b662dcaae893..b10bc79f450e 100644
--- a/pkgs/by-name/im/imposm/package.nix
+++ b/pkgs/by-name/im/imposm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "imposm";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "omniscale";
     repo = "imposm3";
-    rev = "v${version}";
-    hash = "sha256-4PwJzR/xeVdqAiHXzMAqI2m8qeqFXLZxy9V3o59eKwA=";
+    tag = "v${version}";
+    hash = "sha256-PF7pi2UTZJe7WzfaJrQrOGusO/RRfh8KNz8YyrVcBvg=";
   };
 
   vendorHash = null;
@@ -32,12 +32,12 @@ buildGoModule rec {
   # requires network access
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Imposm imports OpenStreetMap data into PostGIS";
     homepage = "https://imposm.org/";
     changelog = "https://github.com/omniscale/imposm3/releases/tag/${src.rev}";
-    license = licenses.apsl20;
-    maintainers = with maintainers; [ sikmir ];
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "imposm";
   };
 }
