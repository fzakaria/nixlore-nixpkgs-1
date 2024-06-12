From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] alice: lowercase pname
Date: Wed, 12 Jun 2024 04:43:09 +0000
Message-ID: <319219.patch.3620f613a7c7@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/3620f613a7c7fa21ead9e3645b890d03a2c1d550
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/alice/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/alice/default.nix b/pkgs/data/fonts/alice/default.nix
index 985ba09926f4..476785273b1f 100644
--- a/pkgs/data/fonts/alice/default.nix
+++ b/pkgs/data/fonts/alice/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchzip }:
 
-stdenv.mkDerivation (attrs: {
-  pname = "Alice";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alice";
   version = "2.003";
 
   outputs = [ "out" "woff2" ];
 
   src = fetchzip {
-    url = with attrs; "https://github.com/cyrealtype/${pname}/releases/download/v${version}/${pname}-v${version}.zip";
+    url = with finalAttrs; "https://github.com/cyrealtype/alice/releases/download/v${version}/alice-v${version}.zip";
     stripRoot = false;
     hash = "sha256-p+tE3DECfJyBIPyafGZ8jDYQ1lPb+iAnEwLyaUy7DW0=";
   };
