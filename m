From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] echoip: add updateScript
Date: Thu, 22 May 2025 22:13:36 +0000
Message-ID: <409921.patch.bd56cec8d3a2@nixpkgs.nixlore.dev>
In-Reply-To: <409921@nixpkgs.nixlore.dev>
References: <409921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409921/commits/bd56cec8d3a2c20704e135a26da0060ebc191754
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echoip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ec/echoip/package.nix b/pkgs/by-name/ec/echoip/package.nix
index 33f8db77805d..eb7029d40df7 100644
--- a/pkgs/by-name/ec/echoip/package.nix
+++ b/pkgs/by-name/ec/echoip/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nixosTests,
+  nix-update-script,
 }:
 
 buildGoModule {
@@ -29,6 +30,7 @@ buildGoModule {
 
   passthru = {
     tests = { inherit (nixosTests) echoip; };
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
   meta = {
