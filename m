From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fishnet: prefer tag rather than rev for fetchFromGitHub
Date: Thu, 10 Apr 2025 15:38:49 +0000
Message-ID: <397709.patch.bdce1c44a26a@nixpkgs.nixlore.dev>
In-Reply-To: <397709@nixpkgs.nixlore.dev>
References: <397709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397709/commits/bdce1c44a26a09891c680d9dfdcbc38b3954628c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces reverted 65a333600d5c88a98d674f637d092807cfc12253
again only for this package.
---
 pkgs/by-name/fi/fishnet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
index 8dc4a9eb9734..e45a41c8b2e1 100644
--- a/pkgs/by-name/fi/fishnet/package.nix
+++ b/pkgs/by-name/fi/fishnet/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "lichess-org";
     repo = "fishnet";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JhllThFiHeC/5AAFwwZQ0mgbENIWP1cA7aD01DeDVL8=";
     fetchSubmodules = true;
   };
