From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nilaway: 0-unstable-2024-10-10 -> 0-unstable-2025-03-07
Date: Mon, 10 Mar 2025 20:16:35 +0000
Message-ID: <388800.patch.1f5a39ac7b49@nixpkgs.nixlore.dev>
In-Reply-To: <388800@nixpkgs.nixlore.dev>
References: <388800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388800/commits/1f5a39ac7b49182ef8db9496db43ab973b0f9a3a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes build after the Go 1.24 upgrade in staging-next: https://hydra.nixos.org/build/291836003/log/tail
---
 pkgs/by-name/ni/nilaway/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index 4a899e7ef690..f333cb03e103 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "nilaway";
-  version = "0-unstable-2024-10-10";
+  version = "0-unstable-2025-03-07";
 
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "nilaway";
-    rev = "ba14292918d814eeaea4de62da2ad0daae92f8b0";
-    hash = "sha256-HAfuhGxmnMJvkz2vxBZ5kWsgSIw5KKlZp36HCLfCRxo=";
+    rev = "19305c7c699bd0d370acd26d6769df1d7af8fb29";
+    hash = "sha256-99L9dF76vZbh1NdXtKu5Bcnnca94Roybm3q18SDmZAk=";
   };
 
-  vendorHash = "sha256-5qaEvQoK5S0svqzFAbJb8wy8yApyRpz4QE8sOhcjdaA=";
+  vendorHash = "sha256-pthCLpy5pISKwdmeaJxPq8BxJLUwLwS2/hGMBt6/O4I=";
 
   subPackages = [ "cmd/nilaway" ];
   excludedPackages = [ "tools" ];
