From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typos: add updateScript
Date: Sun, 10 Nov 2024 13:09:01 +0000
Message-ID: <354982.patch.8bc113158cd2@nixpkgs.nixlore.dev>
In-Reply-To: <354982@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982/commits/8bc113158cd286ad0145ffef80b293546d2fc5c3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index 03c593cdbe44..392961d37220 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   testers,
+  nix-update-script,
   typos,
 }:
 
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     tests.version = testers.testVersion { package = typos; };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
