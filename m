From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castxml: remove strict deps
Date: Wed, 15 May 2024 13:48:08 +0000
Message-ID: <311950.patch.a31ec9d55b6f@nixpkgs.nixlore.dev>
In-Reply-To: <311950@nixpkgs.nixlore.dev>
References: <311950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311950/commits/a31ec9d55b6f76ad2123dfaf3d78b2a1e8605919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictDeps breaks darwin build
---
 pkgs/by-name/ca/castxml/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index 2b0a255bbdc8..9ddae17d0082 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -57,8 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
   # mostly because it checks command line and nix append -isystem and all
   doCheck = false;
 
-  strictDeps = true;
-
   # -E exclude 4 tests based on names
   # see https://github.com/CastXML/CastXML/issues/90
   checkPhase = ''
