From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sirula: add update script
Date: Wed, 08 Jan 2025 01:15:14 +0000
Message-ID: <371977.patch.2d2b75968dee@nixpkgs.nixlore.dev>
In-Reply-To: <371977@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977/commits/2d2b75968dee68b734bf39576e98ee614164096c
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirula/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
index abdef781f0a9..9b804d8c1328 100644
--- a/pkgs/by-name/si/sirula/package.nix
+++ b/pkgs/by-name/si/sirula/package.nix
@@ -1,4 +1,5 @@
 {
+  nix-update-script,
   lib,
   fetchFromGitHub,
   rustPlatform,
@@ -28,6 +29,8 @@ rustPlatform.buildRustPackage rec {
     gtk-layer-shell
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Simple app launcher for wayland written in rust";
     homepage = "https://github.com/DorianRudolph/sirula";
