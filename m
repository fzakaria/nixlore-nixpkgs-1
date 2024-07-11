From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] nixos/piped: fix test
Date: Thu, 11 Jul 2024 02:34:23 +0000
Message-ID: <326238.patch.4142dd505709@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/4142dd505709ffe5f8363a91976fb6b46662c725
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/piped.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/piped.nix b/nixos/tests/piped.nix
index 4a30dbb6258c..5537149cbb52 100644
--- a/nixos/tests/piped.nix
+++ b/nixos/tests/piped.nix
@@ -2,14 +2,11 @@ import ./make-test-python.nix ({pkgs, ...}: {
   name = "piped";
 
   meta = {
-    maintainers = with pkgs.lib.maintainers; [defelo];
+    maintainers = with pkgs.lib.maintainers; [ defelo atemu ];
   };
 
   nodes = {
     machine = {
-      config,
-      lib,
-      pkgs,
       ...
     }: {
       services.piped = {
@@ -61,7 +58,7 @@ import ./make-test-python.nix ({pkgs, ...}: {
     machine.succeed("curl -s http://piped.example.com/ | grep '<title>Piped</title>'")
 
     asset = next(
-      x for x in Path("${pkgs.piped}/assets").iterdir()
+      x for x in Path("${pkgs.piped-frontend}/assets").iterdir()
       if re.match(r"index-[a-zA-Z0-9_]+\.js", x.name)
       and "pipedapi.kavin.rocks" in x.read_text()
     )
