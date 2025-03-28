From: "SudoTroll" <tanvir.ahmed.tonoy.bd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitmagnet: 0.9.5 -> 0.10.0
Date: Fri, 28 Mar 2025 11:41:06 +0000
Message-ID: <393985.patch.19cbdf461bc7@nixpkgs.nixlore.dev>
In-Reply-To: <393985@nixpkgs.nixlore.dev>
References: <393985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393985/commits/19cbdf461bc7de8f3b2ca1cc26423885b4c3d721
X-GitHub-Login: nanokoala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitmagnet/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitmagnet/package.nix b/pkgs/by-name/bi/bitmagnet/package.nix
index 6cee45afd8e0..8dbb3f05dd5c 100644
--- a/pkgs/by-name/bi/bitmagnet/package.nix
+++ b/pkgs/by-name/bi/bitmagnet/package.nix
@@ -1,22 +1,22 @@
 {
   lib,
-  buildGo122Module, # builds, but does not start on 1.23
+  buildGo123Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-buildGo122Module rec {
+buildGo123Module rec {
   pname = "bitmagnet";
-  version = "0.9.5";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "bitmagnet-io";
     repo = "bitmagnet";
     rev = "v${version}";
-    hash = "sha256-so9GD9hyGfuqqYq61OD1WJXba22cR4msOPp1wLI5vAU=";
+    hash = "sha256-KgpKpnOVtS3VoIqKhIzDvbdR54M014tQj2/ufhWMZDo=";
   };
 
-  vendorHash = "sha256-aauXgHPZbSiTW9utuHXzJr7GsWs/2aFiGuukA/B9BRc=";
+  vendorHash = "sha256-Scper1eR6I4pCXus/jytSpW8a1omg7sJIPvOn3jYcLM=";
 
   ldflags = [
     "-s"
@@ -33,7 +33,7 @@ buildGo122Module rec {
     longDescription = ''
       A self-hosted BitTorrent indexer, DHT crawler, content classifier and torrent search engine with web UI, GraphQL API and Servarr stack integration.
     '';
-    homepage = "https://bitmagnet.io/";
+    homepage = "https://bitmagnet.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ viraptor ];
     mainProgram = "bitmagnet";
