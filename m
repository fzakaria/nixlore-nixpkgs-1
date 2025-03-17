From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/77] opnborg: add nix-update-script hook
Date: Mon, 17 Mar 2025 14:19:21 +0000
Message-ID: <390686.patch.883d5139df69@nixpkgs.nixlore.dev>
In-Reply-To: <390686@nixpkgs.nixlore.dev>
References: <390686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390686/commits/883d5139df69b2b32bf48d2209c8730b66d26897
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnborg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
index d91d2d443381..be65fe8c6887 100644
--- a/pkgs/by-name/op/opnborg/package.nix
+++ b/pkgs/by-name/op/opnborg/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "opnborg";
@@ -21,6 +22,8 @@ buildGoModule rec {
     "-w"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/paepckehh/opnborg/releases/tag/v${version}";
     homepage = "https://paepcke.de/opnborg";
