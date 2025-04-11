From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] bluetuith: use finalAttrs
Date: Fri, 11 Apr 2025 11:06:52 +0000
Message-ID: <397910.patch.b84bfe699a26@nixpkgs.nixlore.dev>
In-Reply-To: <397910@nixpkgs.nixlore.dev>
References: <397910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397910/commits/b84bfe699a264ed543a1d8ce44466930b57d96a3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/bl/bluetuith/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index 3d6e2cc30e1a..46d9f0f64ece 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "bluetuith";
   version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "darkhz";
-    repo = pname;
-    rev = "v${version}";
+    repo = "bluetuith";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-yXH/koNT4ec/SOZhSU01iPNAfD1MdMjM2+wNmjXWsrk=";
   };
 
@@ -23,7 +23,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/darkhz/bluetuith/cmd.Version=${version}@nixpkgs"
+    "-X github.com/darkhz/bluetuith/cmd.Version=${finalAttrs.version}@nixpkgs"
   ];
 
   passthru.updateScript = nix-update-script { };
@@ -47,4 +47,4 @@ buildGoModule rec {
       katexochen
     ];
   };
-}
+})
