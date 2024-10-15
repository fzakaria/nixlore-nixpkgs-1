From: "Amy Pennucci" <apennucci@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtomcrypt: make libtommath a buildInput
Date: Tue, 15 Oct 2024 22:30:21 +0000
Message-ID: <348905.patch.8d43944511a3@nixpkgs.nixlore.dev>
In-Reply-To: <348905@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905/commits/8d43944511a31638fe2b59bd6907359ae5e24626
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtomcrypt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
index 898ee5ac51fb..6168e5cebec3 100644
--- a/pkgs/development/libraries/libtomcrypt/default.nix
+++ b/pkgs/development/libraries/libtomcrypt/default.nix
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ libtool libtommath ];
+  nativeBuildInputs = [ libtool ];
+  buildInputs = [ libtommath ];
 
   postPatch = ''
     substituteInPlace makefile.shared --replace "LIBTOOL:=glibtool" "LIBTOOL:=libtool"
