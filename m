From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-musicfox: 4.5.3 -> 4.5.7
Date: Sun, 24 Nov 2024 08:32:27 +0000
Message-ID: <358645.patch.1c3b38f76144@nixpkgs.nixlore.dev>
In-Reply-To: <358645@nixpkgs.nixlore.dev>
References: <358645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358645/commits/1c3b38f76144a011569f2e4ca1123190d9fa6803
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-musicfox/go-musicfox/compare/v4.5.3...v4.5.7
Changelog:
https://github.com/go-musicfox/go-musicfox/releases/tag/v4.5.4
https://github.com/go-musicfox/go-musicfox/releases/tag/v4.5.5
https://github.com/go-musicfox/go-musicfox/releases/tag/v4.5.6
https://github.com/go-musicfox/go-musicfox/releases/tag/v4.5.7
(cherry picked from commit b79710e0affa31fb83a376801702acb6fb4906ab)
---
 pkgs/by-name/go/go-musicfox/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/go-musicfox/package.nix b/pkgs/by-name/go/go-musicfox/package.nix
index d0da4ce048b1..401c4669b432 100644
--- a/pkgs/by-name/go/go-musicfox/package.nix
+++ b/pkgs/by-name/go/go-musicfox/package.nix
@@ -10,18 +10,18 @@
 
 buildGoModule rec {
   pname = "go-musicfox";
-  version = "4.5.3";
+  version = "4.5.7";
 
   src = fetchFromGitHub {
     owner = "go-musicfox";
     repo = "go-musicfox";
     rev = "v${version}";
-    hash = "sha256-qf4XAAfWWlHAnNGhXaYpnjj+2z+/lWOHaTyv8R4UDgQ=";
+    hash = "sha256-x3j+gfPRPkDJq9dF2NZBqvRWhnthQ8Y1TUE6xV0qFVU=";
   };
 
   deleteVendor = true;
 
-  vendorHash = "sha256-oz/kVp/Jj2Lmo19UFOn2VPD/iWbSRCbmKy8fK8RdkYs=";
+  vendorHash = "sha256-ItZMt6LLOQ/ZRBKAGjD72cTzK39l/ffXpXbODm9MCh8=";
 
   subPackages = [ "cmd/musicfox.go" ];
 
@@ -43,11 +43,11 @@ buildGoModule rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Terminal netease cloud music client written in Go";
     homepage = "https://github.com/anhoder/go-musicfox";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "musicfox";
-    maintainers = with maintainers; [ zendo Ruixi-rebirth aleksana ];
+    maintainers = with lib.maintainers; [ zendo Ruixi-rebirth aleksana ];
   };
 }
