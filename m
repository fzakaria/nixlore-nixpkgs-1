From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sassc: enable parallel building
Date: Mon, 16 Sep 2024 15:39:36 +0000
Message-ID: <342336.patch.1fbbbbf40ee1@nixpkgs.nixlore.dev>
In-Reply-To: <342336@nixpkgs.nixlore.dev>
References: <342336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342336/commits/1fbbbbf40ee143ada157639072274667cb25c4f8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j20.
---
 pkgs/development/tools/sassc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/sassc/default.nix b/pkgs/development/tools/sassc/default.nix
index 84488e0cb860..3501f826895e 100644
--- a/pkgs/development/tools/sassc/default.nix
+++ b/pkgs/development/tools/sassc/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libsass ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Front-end for libsass";
     homepage = "https://github.com/sass/sassc/";
