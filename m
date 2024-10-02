From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] invidious-router: add `updateScript`
Date: Wed, 02 Oct 2024 05:38:34 +0000
Message-ID: <345852.patch.94c6a192b61d@nixpkgs.nixlore.dev>
In-Reply-To: <345852@nixpkgs.nixlore.dev>
References: <345852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345852/commits/94c6a192b61da2d18d35b74c396dcd188fc7393c
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invidious-router/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
index 4bee845d2909..5ac25de4e2a2 100644
--- a/pkgs/by-name/in/invidious-router/package.nix
+++ b/pkgs/by-name/in/invidious-router/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
+  nix-update-script,
 }:
 let
   version = "1.2";
@@ -19,6 +20,8 @@ buildGoModule {
 
   vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
 
+  passthru.updateScript = nix-update-script { };
+
   doCheck = true;
 
   meta = {
