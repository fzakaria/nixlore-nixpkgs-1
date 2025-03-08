From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsinfo: add nix-update-script hook
Date: Sat, 08 Mar 2025 07:09:03 +0000
Message-ID: <388142.patch.01f13973be23@nixpkgs.nixlore.dev>
In-Reply-To: <388142@nixpkgs.nixlore.dev>
References: <388142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388142/commits/01f13973be23f97a18be721b28a404e4c81392e7
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsinfo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tl/tlsinfo/package.nix b/pkgs/by-name/tl/tlsinfo/package.nix
index a7edebae7736..6c5a56257a89 100644
--- a/pkgs/by-name/tl/tlsinfo/package.nix
+++ b/pkgs/by-name/tl/tlsinfo/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -22,6 +23,8 @@ buildGoModule rec {
     "-w"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/paepckehh/tlsinfo/releases/tag/v${version}";
     homepage = "https://paepcke.de/tlsinfo";
