From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add update script
Date: Wed, 12 Feb 2025 09:36:34 +0000
Message-ID: <381414.patch.7309a1da2598@nixpkgs.nixlore.dev>
In-Reply-To: <381414@nixpkgs.nixlore.dev>
References: <381414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381414/commits/7309a1da2598f7e791cd7fea932b30f88492cdef
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zk/zk/package.nix b/pkgs/by-name/zk/zk/package.nix
index 4f02ee01d544..78cfb7ae281a 100644
--- a/pkgs/by-name/zk/zk/package.nix
+++ b/pkgs/by-name/zk/zk/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -28,6 +29,8 @@ buildGoModule rec {
     "-X=main.Version=${version}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   tags = [ "fts5" ];
 
   meta = with lib; {
