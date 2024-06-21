From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamin: fix build on new compilers
Date: Fri, 21 Jun 2024 11:15:00 +0000
Message-ID: <321483.patch.3de37ef46a9b@nixpkgs.nixlore.dev>
In-Reply-To: <321483@nixpkgs.nixlore.dev>
References: <321483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321483/commits/3de37ef46a9ba8a717adfad2b78d587f6f264de4
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gamin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gamin/default.nix b/pkgs/development/libraries/gamin/default.nix
index e2d32fd64527..78f095b3c0e1 100644
--- a/pkgs/development/libraries/gamin/default.nix
+++ b/pkgs/development/libraries/gamin/default.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "18cr51y5qacvs2fc2p1bqv32rs8bzgs6l67zhasyl45yx055y218";
   };
 
+  CFLAGS = "-std=gnu89";
+
   nativeBuildInputs = [ pkg-config autoreconfHook ];
 
   buildInputs = [ glib ];
