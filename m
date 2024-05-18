From: "Ivan Kirilov Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add meta info to package
Date: Sat, 18 May 2024 17:50:59 +0000
Message-ID: <312706.patch.c0c86bc04068@nixpkgs.nixlore.dev>
In-Reply-To: <312706@nixpkgs.nixlore.dev>
References: <312706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312706/commits/c0c86bc0406801e2658bf23bce2fe9c0f30d7084
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/solid-server/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/solid-server/default.nix b/pkgs/servers/solid-server/default.nix
index 45a4cfaebfcf..88aa9bb5a946 100644
--- a/pkgs/servers/solid-server/default.nix
+++ b/pkgs/servers/solid-server/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs }:
+{ stdenv, pkgs, lib }:
 
 let
   nodePackages = import ./node-packages.nix {
@@ -8,4 +8,12 @@ let
 in
 nodePackages."@solid/community-server".override {
   pname = "community-solid-server";
+  meta = {
+    description = "Community Solid Server: an open and modular implementation of the Solid specifications";
+    homepage = "https://github.com/CommunitySolidServer/CommunitySolidServer";
+    changelog = "https://github.com/CommunitySolidServer/CommunitySolidServer/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "community-solid-server";
+    maintainers = with lib.maintainers; [ ivandimitrov8080 ];
+  };
 }
