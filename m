From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtypist: fix new clang
Date: Mon, 29 Apr 2024 01:25:07 +0000
Message-ID: <307598.patch.837003bc8083@nixpkgs.nixlore.dev>
In-Reply-To: <307598@nixpkgs.nixlore.dev>
References: <307598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307598/commits/837003bc80832392f181105c69c8d4eaf1cde064
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New clang defaults to C standard higher than 89. Gtypist fails to
compile with that.
Explicitly set gnu89 when compiling instead.
---
 pkgs/games/gtypist/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/gtypist/default.nix b/pkgs/games/gtypist/default.nix
index 43b95bacefc8..169b0fa77db0 100644
--- a/pkgs/games/gtypist/default.nix
+++ b/pkgs/games/gtypist/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0xzrkkmj0b1dw3yr0m9hml2y634cc4h61im6zwcq57s7285z8fn1";
   };
 
+  CFLAGS = "-std=gnu89";
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ ncurses perl fortune ]
    ++ lib.optional stdenv.isDarwin libiconv;
